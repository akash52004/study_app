import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';
import 'dart:convert';

void main() => runApp(DreamStudyApp());

class DreamStudyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DreamStudy',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    ContentLibraryScreen(),
    DreamJournalScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Learn'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Journal'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('DreamStudy'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.purple.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Evening!',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Ready for tonight\'s learning session?',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Quick Actions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildActionCard(
                    context,
                    'Start Learning',
                    Icons.play_arrow,
                    Colors.green,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => ContentLibraryScreen())),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildActionCard(
                    context,
                    'Dream Journal',
                    Icons.edit,
                    Colors.blue,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => DreamJournalScreen())),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              'Your Progress',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            _buildProgressCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Sessions This Week', style: TextStyle(fontWeight: FontWeight.w600)),
              Text('3/7', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 8),
          LinearProgressIndicator(
            value: 3/7,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation(Colors.deepPurple),
          ),
        ],
      ),
    );
  }
}

// Enhanced topics list with video content
final List<Map<String, dynamic>> topics = [
  {
    'title': 'Physics - Light & Optics',
    'description': 'Learn about lenses, refraction, and light behavior',
    'thumb': 'https://upload.wikimedia.org/wikipedia/commons/6/6b/Convex_lens.png',
    'video': 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    'body': 'Light travels in straight lines and can be bent by lenses. Convex lenses converge light rays to a focal point, while concave lenses diverge them. This fundamental principle is used in cameras, telescopes, microscopes, and eyeglasses.',
    'keyPoints': [
      'Light travels at 299,792,458 m/s in vacuum',
      'Convex lenses are thicker in the middle',
      'Focal length determines lens strength',
      'Used in cameras and telescopes'
    ]
  },
  {
    'title': 'Biology - Cell Structure',
    'description': 'Explore the basic units of life',
    'thumb': 'https://upload.wikimedia.org/wikipedia/commons/1/1a/Animal_cell_structure.png',
    'video': 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    'body': 'Cells are the basic structural and functional units of all living organisms. They contain organelles that perform specific functions necessary for life.',
    'keyPoints': [
      'Nucleus controls cell activities',
      'Mitochondria produce energy',
      'Cell membrane controls what enters/exits',
      'Ribosomes make proteins'
    ]
  },
  {
    'title': 'Chemistry - Atomic Structure',
    'description': 'Understanding atoms and their components',
    'thumb': 'https://upload.wikimedia.org/wikipedia/commons/0/0f/Stylised_atom_with_three_Bohr_model_orbits_and_stylised_nucleus.png',
    'video': 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    'body': 'Atoms consist of protons, neutrons, and electrons. Protons and neutrons form the nucleus, while electrons orbit around it in energy levels.',
    'keyPoints': [
      'Protons have positive charge',
      'Electrons have negative charge',
      'Neutrons are electrically neutral',
      'Electrons orbit in energy levels'
    ]
  },
];

class ContentLibraryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Learning Content'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: topics.length,
        separatorBuilder: (_, __) => SizedBox(height: 12),
        itemBuilder: (context, index) {
          final topic = topics[index];
          return Card(
            elevation: 3,
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(topic['thumb']),
                backgroundColor: Colors.grey.shade200,
              ),
              title: Text(topic['title'], style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(topic['description']),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_circle_fill, color: Colors.green),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ContentDetailScreen(topic: topic),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ContentDetailScreen extends StatefulWidget {
  final Map<String, dynamic> topic;

  ContentDetailScreen({required this.topic});

  @override
  _ContentDetailScreenState createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  void _initializeVideo() async {
    final videoUrl = widget.topic['video'] as String?;
    if (videoUrl != null && videoUrl.isNotEmpty) {
      try {
        _videoController = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
        await _videoController.initialize();

        _chewieController = ChewieController(
          videoPlayerController: _videoController,
          autoPlay: false,
          looping: false,
          aspectRatio: _videoController.value.aspectRatio,
        );

        setState(() {
          _isLoading = false;
        });
      } catch (e) {
        print('Error initializing video: $e');
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.topic;

    return Scaffold(
      appBar: AppBar(
        title: Text(topic['title']),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Player Section
            if (_isLoading)
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_chewieController != null && _videoController.value.isInitialized)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: AspectRatio(
                    aspectRatio: _videoController.value.aspectRatio,
                    child: Chewie(controller: _chewieController!),
                  ),
                ),
              )
            else
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.video_library, size: 48, color: Colors.grey),
                      SizedBox(height: 8),
                      Text('Video not available', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),

            SizedBox(height: 20),

            // Content Section
            Text(
              'Overview',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              topic['body'],
              style: TextStyle(fontSize: 16, height: 1.6),
            ),

            SizedBox(height: 24),

            // Key Points Section
            if (topic['keyPoints'] != null) ...[
              Text(
                'Key Points to Remember',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              ...topic['keyPoints'].map<Widget>((point) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(point, style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],

            SizedBox(height: 32),

            // Action Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  _showPreSleepReminder(context);
                },
                icon: Icon(Icons.bedtime),
                label: Text('Set Pre-Sleep Reminder'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPreSleepReminder(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pre-Sleep Reminder Set'),
        content: Text('Review this topic again 30 minutes before bedtime for better dream incorporation.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Got it!'),
          ),
        ],
      ),
    );
  }
}

class DreamJournalScreen extends StatefulWidget {
  @override
  _DreamJournalScreenState createState() => _DreamJournalScreenState();
}

class _DreamJournalScreenState extends State<DreamJournalScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _dreamEntries = [];

  @override
  void initState() {
    super.initState();
    _loadDreamEntries();
  }

  Future<void> _loadDreamEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final String? entriesJson = prefs.getString('dream_entries');
    if (entriesJson != null) {
      final List<dynamic> entriesList = json.decode(entriesJson);
      setState(() {
        _dreamEntries = entriesList.cast<Map<String, dynamic>>();
      });
    }
  }

  Future<void> _saveDreamEntry() async {
    if (_controller.text.isEmpty) return;

    final newEntry = {
      'date': DateTime.now().toIso8601String(),
      'content': _controller.text,
      'tags': _extractTags(_controller.text),
    };

    setState(() {
      _dreamEntries.insert(0, newEntry);
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('dream_entries', json.encode(_dreamEntries));

    _controller.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Dream entry saved!')),
    );
  }

  List<String> _extractTags(String content) {
    final List<String> scienceKeywords = [
      'physics', 'chemistry', 'biology', 'lens', 'light', 'atom', 'cell',
      'teacher', 'classroom', 'study', 'learn', 'experiment'
    ];

    final List<String> foundTags = [];
    final String lowerContent = content.toLowerCase();

    for (String keyword in scienceKeywords) {
      if (lowerContent.contains(keyword)) {
        foundTags.add(keyword);
      }
    }

    return foundTags;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dream Journal'),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Record Your Dream',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: _controller,
                  maxLines: 6,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    hintText: 'Describe your dream in detail...\n\nDid you see any concepts you studied? Any teachers or learning scenarios?',
                    hintStyle: TextStyle(color: Colors.grey.shade500),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _saveDreamEntry,
                        icon: Icon(Icons.save),
                        label: Text('Save Entry'),
                      ),
                    ),
                    SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () => _controller.clear(),
                      icon: Icon(Icons.clear),
                      label: Text('Clear'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                        foregroundColor: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Divider(),

          Expanded(
            child: _dreamEntries.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.nights_stay, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No dream entries yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Start recording your dreams to track learning patterns',
                    style: TextStyle(color: Colors.grey.shade600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _dreamEntries.length,
              itemBuilder: (context, index) {
                final entry = _dreamEntries[index];
                final date = DateTime.parse(entry['date']);
                final tags = List<String>.from(entry['tags'] ?? []);

                return Card(
                  margin: EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${date.day}/${date.month}/${date.year}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                            if (tags.isNotEmpty)
                              Icon(Icons.label, color: Colors.green, size: 16),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(entry['content']),
                        if (tags.isNotEmpty) ...[
                          SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            children: tags.map((tag) {
                              return Chip(
                                label: Text(tag, style: TextStyle(fontSize: 12)),
                                backgroundColor: Colors.green.shade100,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.deepPurple,
                    child: Icon(Icons.person, size: 30, color: Colors.white),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Dream Learner', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Learning through dreams', style: TextStyle(color: Colors.grey.shade600)),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),

            _buildStatsSection(),

            SizedBox(height: 24),

            _buildSettingsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Your Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildStatCard('Sessions', '12', Icons.school)),
            SizedBox(width: 12),
            Expanded(child: _buildStatCard('Dreams', '8', Icons.nights_stay)),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildStatCard('Streak', '5 days', Icons.local_fire_department)),
            SizedBox(width: 12),
            Expanded(child: _buildStatCard('Topics', '3', Icons.topic)),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 24),
          SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        _buildSettingsTile('Notifications', Icons.notifications, () {}),
        _buildSettingsTile('Reminder Time', Icons.schedule, () {}),
        _buildSettingsTile('Data Export', Icons.download, () {}),
        _buildSettingsTile('About', Icons.info, () {
          _showAboutDialog(context);
        }),
      ],
    );
  }

  Widget _buildSettingsTile(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('About DreamStudy'),
        content: Text(
            'DreamStudy helps enhance learning through dream incubation techniques. '
                'By reviewing educational content before sleep, you may increase the '
                'likelihood of dreaming about the studied material, potentially '
                'reinforcing memory consolidation.\n\n'
                'Version 1.0.0'
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }
}
