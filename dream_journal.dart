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
          // Input Section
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

          // Previous Entries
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
