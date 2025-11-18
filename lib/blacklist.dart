import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BlacklistPage extends StatefulWidget {
  const BlacklistPage({Key? key}) : super(key: key);

  @override
  _BlacklistPageState createState() => _BlacklistPageState();
}

class _BlacklistPageState extends State<BlacklistPage> {
  List<Map<String, dynamic>> blacklistedPersons = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _reasonController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadBlacklist();
  }

  void _loadBlacklist() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> blacklistNames = prefs.getStringList('blacklist_names') ?? [];
    List<String> blacklistReasons = prefs.getStringList('blacklist_reasons') ?? [];

    setState(() {
      blacklistedPersons = [];
      for (int i = 0; i < blacklistNames.length; i++) {
        blacklistedPersons.add({
          'name': blacklistNames[i],
          'reason': blacklistReasons.length > i ? blacklistReasons[i] : 'TIDAK ADA ALASAN',
          'date': DateTime.now().toString().substring(0, 10),
          'status': 'BLACKLISTED',
        });
      }
    });
  }

  void _saveBlacklist() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('blacklist_names', blacklistedPersons.map((p) => p['name'] as String).toList());
    await prefs.setStringList('blacklist_reasons', blacklistedPersons.map((p) => p['reason'] as String).toList());
  }

  void _addToBlacklist() {
    if (_nameController.text.isNotEmpty && _reasonController.text.isNotEmpty) {
      setState(() {
        blacklistedPersons.add({
          'name': _nameController.text.toUpperCase(),
          'reason': _reasonController.text.toUpperCase(),
          'date': DateTime.now().toString().substring(0, 10),
          'status': 'BLACKLISTED',
        });
      });
      _saveBlacklist();
      _nameController.clear();
      _reasonController.clear();
      Navigator.pop(context);
    }
  }

  void _removeFromBlacklist(int index) {
    setState(() {
      blacklistedPersons.removeAt(index);
    });
    _saveBlacklist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        title: const Text(
          'BLACKLIST',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => _showAddBlacklistDialog(),
          ),
        ],
      ),
      body: blacklistedPersons.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.verified_user,
                    size: 80,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'BLACKLIST KOSONG',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: blacklistedPersons.length,
              itemBuilder: (context, index) {
                final person = blacklistedPersons[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E2E2E),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: Colors.black.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.block,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  person['name'],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.black87,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    person['status'],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _removeFromBlacklist(index),
                            icon: const Icon(
                              Icons.delete,
                              color: Color(0xFF8B0000),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ALASAN:',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[400],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              person['reason'],
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddBlacklistDialog(),
        backgroundColor: Colors.black87,
        child: const Icon(
          Icons.block,
          color: Colors.white,
        ),
      ),
    );
  }

  void _showAddBlacklistDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2E2E2E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        title: const Text(
          'TAMBAH KE BLACKLIST',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'NAMA ORANG',
                labelStyle: TextStyle(color: Colors.grey[400]),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black87),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _reasonController,
              maxLines: 3,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'ALASAN BLACKLIST',
                labelStyle: TextStyle(color: Colors.grey[400]),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black87),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'BATAL',
              style: TextStyle(color: Colors.grey[400]),
            ),
          ),
          ElevatedButton(
            onPressed: _addToBlacklist,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black87,
            ),
            child: const Text(
              'BLACKLIST',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}