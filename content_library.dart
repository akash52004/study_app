class ContentLibraryScreen extends StatefulWidget {
  @override
  _ContentLibraryScreenState createState() => _ContentLibraryScreenState();
}

class _ContentLibraryScreenState extends State<ContentLibraryScreen> {
  final List<Map<String, dynamic>> topics = [
    {
      'title': 'Physics - Light & Optics',
      'description': 'Learn about lenses, refraction, and light behavior',
      'icon': Icons.lightbulb_outline,
      'color': Colors.blue,
      'content': {
        'text': 'Light travels in straight lines and can be bent by lenses. Convex lenses converge light rays to a focal point, while concave lenses diverge them.',
        'image': 'https://upload.wikimedia.org/wikipedia/commons/6/6b/Convex_lens.png',
        'keyPoints': [
          'Light travels at 299,792,458 m/s in vacuum',
          'Convex lenses are thicker in the middle',
          'Focal length determines lens strength',
        ]
      }
    },
    {
      'title': 'Biology - Cell Structure',
      'description': 'Explore the basic units of life',
      'icon': Icons.biotech,
      'color': Colors.green,
      'content': {
        'text': 'Cells are the basic structural and functional units of all living organisms. They contain organelles that perform specific functions.',
        'image': 'https://upload.wikimedia.org/wikipedia/commons/1/1a/Animal_cell_structure.png',
        'keyPoints': [
          'Nucleus controls cell activities',
          'Mitochondria produce energy',
          'Cell membrane controls what enters/exits',
        ]
      }
    },
    {
      'title': 'Chemistry - Atomic Structure',
      'description': 'Understanding atoms and their components',
      'icon': Icons.science,
      'color': Colors.orange,
      'content': {
        'text': 'Atoms consist of protons, neutrons, and electrons. Protons and neutrons form the nucleus, while electrons orbit around it.',
        'image': 'https://upload.wikimedia.org/wikipedia/commons/0/0f/Stylised_atom_with_three_Bohr_model_orbits_and_stylised_nucleus.png',
        'keyPoints': [
          'Protons have positive charge',
          'Electrons have negative charge',
          'Neutrons are electrically neutral',
        ]
      }
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Learning Content'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: topics.length,
        itemBuilder: (context, index) {
          final topic = topics[index];
          return Card(
            margin: EdgeInsets.only(bottom: 16),
            elevation: 3,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: topic['color'].withOpacity(0.2),
                child: Icon(topic['icon'], color: topic['color']),
              ),
              title: Text(topic['title'], style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(topic['description']),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ContentDetailScreen(topic: topic),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ContentDetailScreen extends StatelessWidget {
  final Map<String, dynamic> topic;

  ContentDetailScreen({required this.topic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(topic['title']),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            if (topic['content']['image'] != null)
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    topic['content']['image'],
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade200,
                        child: Icon(Icons.image_not_supported, size: 64),
                      );
                    },
                  ),
                ),
              ),

            SizedBox(height: 16),

            // Main Content
            Text(
              'Overview',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              topic['content']['text'],
              style: TextStyle(fontSize: 16, height: 1.5),
            ),

            SizedBox(height: 24),

            // Key Points
            Text(
              'Key Points to Remember',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),

            ...topic['content']['keyPoints'].map<Widget>((point) {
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
