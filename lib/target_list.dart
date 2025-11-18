import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TargetListPage extends StatefulWidget {
  const TargetListPage({Key? key}) : super(key: key);

  @override
  _TargetListPageState createState() => _TargetListPageState();
}

class _TargetListPageState extends State<TargetListPage> {
  List<Map<String, dynamic>> targets = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _debtController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTargets();
  }

  void _loadTargets() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> targetNames = prefs.getStringList('target_names') ?? [];
    List<String> targetDebts = prefs.getStringList('target_debts') ?? [];
    List<String> targetPhones = prefs.getStringList('target_phones') ?? [];

    setState(() {
      targets = [];
      for (int i = 0; i < targetNames.length; i++) {
        targets.add({
          'name': targetNames[i],
          'debt': targetDebts.length > i ? targetDebts[i] : '0',
          'phone': targetPhones.length > i ? targetPhones[i] : 'N/A',
          'status': 'AKTIF',
        });
      }
    });
  }

  void _saveTargets() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('target_names', targets.map((t) => t['name'] as String).toList());
    await prefs.setStringList('target_debts', targets.map((t) => t['debt'] as String).toList());
    await prefs.setStringList('target_phones', targets.map((t) => t['phone'] as String).toList());
  }

  void _addTarget() {
    if (_nameController.text.isNotEmpty && _debtController.text.isNotEmpty) {
      setState(() {
        targets.add({
          'name': _nameController.text.toUpperCase(),
          'debt': _debtController.text,
          'phone': _phoneController.text.isNotEmpty ? _phoneController.text : 'N/A',
          'status': 'AKTIF',
        });
      });
      _saveTargets();
      _nameController.clear();
      _debtController.clear();
      _phoneController.clear();
      Navigator.pop(context);
    }
  }

  void _removeTarget(int index) {
    setState(() {
      targets.removeAt(index);
    });
    _saveTargets();
  }

  void _moveToBlacklist(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> blacklistNames = prefs.getStringList('blacklist_names') ?? [];
    List<String> blacklistReasons = prefs.getStringList('blacklist_reasons') ?? [];

    blacklistNames.add(targets[index]['name']);
    blacklistReasons.add('DIPINDAHKAN DARI TARGET LIST');

    await prefs.setStringList('blacklist_names', blacklistNames);
    await prefs.setStringList('blacklist_reasons', blacklistReasons);

    _removeTarget(index);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${targets[index]['name']} DIPINDAHKAN KE BLACKLIST'),
        backgroundColor: Colors.black,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        title: const Text(
          'TARGET LIST',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: const Color(0xFF8B0000),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => _showAddTargetDialog(),
          ),
        ],
      ),
      body: targets.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search_off,
                    size: 80,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'TIDAK ADA TARGET',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tambah target baru untuk memulai operasi',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: targets.length,
              itemBuilder: (context, index) {
                final target = targets[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E2E2E),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: const Color(0xFF8B0000).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: ExpansionTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B0000),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person_pin,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      target['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B0000),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Rp ${target['debt']}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            target['status'],
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    trailing: const Icon(
                      Icons.expand_more,
                      color: Colors.white,
                    ),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow('NOMOR TELEPON:', target['phone']),
                            const SizedBox(height: 8),
                            _buildInfoRow('JUMLAH UTANG:', 'Rp ${target['debt']}'),
                            const SizedBox(height: 8),
                            _buildInfoRow('STATUS:', target['status']),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () => _moveToBlacklist(index),
                                    icon: const Icon(Icons.block, size: 16),
                                    label: const Text('BLACKLIST'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black87,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () => _removeTarget(index),
                                    icon: const Icon(Icons.delete, size: 16),
                                    label: const Text('HAPUS'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF8B0000),
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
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
        onPressed: () => _showAddTargetDialog(),
        backgroundColor: const Color(0xFF8B0000),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  void _showAddTargetDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2E2E2E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        title: Row(
          children: [
            const Icon(
              Icons.person_add,
              color: Color(0xFF8B0000),
            ),
            const SizedBox(width: 8),
            const Text(
              'TAMBAH TARGET',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'NAMA TARGET',
                labelStyle: TextStyle(color: Colors.grey[400]),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF8B0000)),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _debtController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'JUMLAH UTANG (Rp)',
                labelStyle: TextStyle(color: Colors.grey[400]),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF8B0000)),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'NOMOR TELEPON (Opsional)',
                labelStyle: TextStyle(color: Colors.grey[400]),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF8B0000)),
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
            onPressed: _addTarget,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B0000),
            ),
            child: const Text(
              'TAMBAH',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}