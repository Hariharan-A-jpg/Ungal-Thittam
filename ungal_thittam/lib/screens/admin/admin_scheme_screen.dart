import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/scheme_model.dart';
import '../../providers/scheme_provider.dart';

class AdminSchemeScreen extends StatefulWidget {
  const AdminSchemeScreen({super.key});

  @override
  State<AdminSchemeScreen> createState() => _AdminSchemeScreenState();
}

class _AdminSchemeScreenState extends State<AdminSchemeScreen> {
  bool _isSyncing = false;

  void _showAddSchemeDialog(BuildContext context) {
    final nameController = TextEditingController();
    final nameTamilController = TextEditingController();
    final descController = TextEditingController();
    final eligibilityController = TextEditingController();
    final benefitsController = TextEditingController();
    final sourceUrlController = TextEditingController(text: 'https://www.tn.gov.in');
    SchemeCategory selectedCategory = SchemeCategory.education;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.add_task, color: Colors.blue),
              SizedBox(width: 8),
              Text('Add New Scheme', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Scheme Name (English)*'),
                ),
                TextField(
                  controller: nameTamilController,
                  decoration: const InputDecoration(labelText: 'Scheme Name (Tamil)*'),
                ),
                DropdownButtonFormField<SchemeCategory>(
                  value: selectedCategory,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: SchemeCategory.values
                      .map((c) => DropdownMenuItem(value: c, child: Text(c.displayName)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setDialogState(() => selectedCategory = val);
                  },
                ),
                TextField(
                  controller: descController,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                TextField(
                  controller: eligibilityController,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Eligibility Rules'),
                ),
                TextField(
                  controller: benefitsController,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Benefits'),
                ),
                TextField(
                  controller: sourceUrlController,
                  decoration: const InputDecoration(labelText: 'Official Source URL'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;

                final newScheme = SchemeModel(
                  id: 'admin_${DateTime.now().millisecondsSinceEpoch}',
                  name: nameController.text.trim(),
                  nameTamil: nameTamilController.text.trim().isNotEmpty
                      ? nameTamilController.text.trim()
                      : nameController.text.trim(),
                  description: descController.text.trim(),
                  descriptionTamil: descController.text.trim(),
                  category: selectedCategory,
                  eligibility: eligibilityController.text.trim(),
                  eligibilityTamil: eligibilityController.text.trim(),
                  benefits: benefitsController.text.trim(),
                  benefitsTamil: benefitsController.text.trim(),
                  applyLink: sourceUrlController.text.trim(),
                  sourceUrl: sourceUrlController.text.trim(),
                  isCentral: false,
                  tags: [selectedCategory.name, 'admin_added'],
                  lastUpdated: DateTime.now(),
                  verificationStatus: 'verified',
                  dataOrigin: 'admin_panel',
                );

                Provider.of<SchemeProvider>(context, listen: false).addCustomScheme(newScheme);
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('✅ New Scheme added and synced to database!')),
                );
              },
              child: const Text('Save Scheme'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final schemeProvider = Provider.of<SchemeProvider>(context);
    final allSchemes = schemeProvider.allSchemes;

    final freshCount = allSchemes.where((s) => !s.isOutdated && !s.isExpired).length;
    final expiredCount = allSchemes.where((s) => s.isExpired).length;
    final apiSyncedCount = allSchemes.where((s) => s.dataOrigin == 'tn_gov_api' || s.dataOrigin == 'web_scraper').length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Scheme Freshness Portal'),
        backgroundColor: const Color(0xFF1E293B),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Scheme',
            onPressed: () => _showAddSchemeDialog(context),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Freshness Banner Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.published_with_changes, color: Colors.greenAccent, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Data Availability Monitor',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _statMetric('Total', '${allSchemes.length}', Colors.lightBlueAccent),
                      _statMetric('Verified Fresh', '$freshCount', Colors.greenAccent),
                      _statMetric('Live Synced', '$apiSyncedCount', Colors.amberAccent),
                      _statMetric('Expired', '$expiredCount', Colors.redAccent),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _isSyncing
                              ? null
                              : () async {
                                  setState(() => _isSyncing = true);
                                  await schemeProvider.triggerLiveSync(forceScrape: true);
                                  setState(() => _isSyncing = false);
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('⚡ Live Government Sync Complete!')),
                                    );
                                  }
                                },
                          icon: _isSyncing
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                )
                              : const Icon(Icons.sync),
                          label: Text(_isSyncing ? 'Syncing APIs...' : 'Trigger Live Sync / Scraper'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Managed Schemes (${allSchemes.length})',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: () => _showAddSchemeDialog(context),
                  icon: const Icon(Icons.add_circle),
                  label: const Text('Add Scheme'),
                )
              ],
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: allSchemes.length,
              itemBuilder: (context, index) {
                final scheme = allSchemes[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: scheme.isExpired
                          ? Colors.red.withOpacity(0.2)
                          : Colors.green.withOpacity(0.2),
                      child: Text(scheme.category.emoji),
                    ),
                    title: Text(
                      scheme.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Origin: ${scheme.dataOrigin} | Status: ${scheme.verificationStatus}',
                          style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                        ),
                        if (scheme.lastUpdated != null)
                          Text(
                            'Last Updated: ${scheme.lastUpdated.toString().split(' ').first}',
                            style: const TextStyle(fontSize: 11, color: Colors.blueGrey),
                          ),
                      ],
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (val) {
                        if (val == 'verify') {
                          schemeProvider.verifyScheme(scheme.id);
                        } else if (val == 'expire') {
                          schemeProvider.markSchemeExpired(scheme.id);
                        }
                      },
                      itemBuilder: (ctx) => [
                        const PopupMenuItem(
                          value: 'verify',
                          child: Text('Mark Verified'),
                        ),
                        const PopupMenuItem(
                          value: 'expire',
                          child: Text('Mark Expired'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }

  Widget _statMetric(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}
