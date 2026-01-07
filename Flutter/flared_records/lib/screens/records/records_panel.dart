// lib/screens/records/records_panel.dart

import 'package:flutter/material.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:flared_records/miscellaneous/config/api_config.dart';
import 'package:flared_records/l10n/app_localizations.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';

class RecordsPanel extends StatefulWidget {
  const RecordsPanel({super.key});

  @override
  State<RecordsPanel> createState() => _RecordsPanelState();
}

class _RecordsPanelState extends State<RecordsPanel> {
  late Future<List<RecordModel>> _recordsFuture;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    setState(() {
      _recordsFuture = ApiService.getCloudflareDnsRecords();
    });
  }

  Future<void> _logAction(String message, String level) async {
    try {
      final user = ApiConfig.pb.authStore.record;
      final email = user?.getStringValue('email') ?? "unknown";
      await ApiService.createLog({
        "level": level,
        "message": "[$email] $message",
        "service": "Records Panel",
      });
    } catch (e) {
      debugPrint("Logging failed: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 600;

        return Padding(
          padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(l10n, theme, colorScheme, isMobile),
              const SizedBox(height: 32),
              Expanded(
                child: FutureBuilder<List<RecordModel>>(
                  future: _recordsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final records = snapshot.data ?? [];
                    if (records.isEmpty) return Center(child: Text(l10n.noRecordsFound));

                    final Map<String, List<RecordModel>> groupedByZone = {};
                    for (var r in records) {
                      final zoneRecs = r.get<List<RecordModel>>('expand.zone_id');
                      final zoneRec = zoneRecs.isNotEmpty ? zoneRecs.first : null;
                      final zoneName = zoneRec?.getStringValue('zone_name') ?? l10n.unassignedZone;
                      groupedByZone.putIfAbsent(zoneName, () => []).add(r);
                    }

                    return ListView(
                      children: [
                        _buildProviderRoot(
                          title: l10n.cloudflare,
                          icon: Icons.cloud_outlined,
                          colorScheme: colorScheme,
                          theme: theme,
                          children: groupedByZone.keys.map((zoneName) {
                            return _buildZoneTree(zoneName, groupedByZone[zoneName]!, theme, colorScheme, l10n, isMobile);
                          }).toList(),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProviderRoot({
    required String title,
    required IconData icon,
    required ColorScheme colorScheme,
    required ThemeData theme,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
      ),
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: true,
          leading: CircleAvatar(
            backgroundColor: colorScheme.primary,
            child: Icon(icon, color: colorScheme.onPrimary, size: 20),
          ),
          title: Text(
            title.toUpperCase(),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: colorScheme.primary,
            ),
          ),
          childrenPadding: const EdgeInsets.all(12),
          children: children,
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n, ThemeData theme, ColorScheme colorScheme, bool isMobile) {
    final titleSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.dnsRecordsTitle, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text(l10n.dnsRecordsSubtitle, style: theme.textTheme.bodyMedium),
      ],
    );

    final actionSection = Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildAddZonesMenu(l10n, colorScheme, context),
        _buildAddRecordMenu(l10n, colorScheme, context),
      ],
    );

    return isMobile 
        ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [titleSection, const SizedBox(height: 16), actionSection])
        : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [titleSection, actionSection]);
  }

  Widget _buildAddRecordMenu(AppLocalizations l10n, ColorScheme cs, BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: l10n.addRecordTooltip,
      onSelected: (val) {
        if (val == 'cloudflare') _showRecordDialog(l10n);
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: 'cloudflare', child: ListTile(leading: const Icon(Icons.cloud_outlined), title: Text(l10n.cloudflare), contentPadding: EdgeInsets.zero)),
        PopupMenuItem(enabled: false, value: 'namecheap', child: ListTile(leading: const Icon(Icons.star_outline), title: Text("${l10n.namecheap} (${l10n.soon})"), contentPadding: EdgeInsets.zero)),
      ],
      child: FilledButton.icon(
        onPressed: null,
        icon: const Icon(Icons.add_link),
        label: Text(l10n.addRecord),
        style: FilledButton.styleFrom(disabledBackgroundColor: cs.primary, disabledForegroundColor: cs.onPrimary),
      ),
    );
  }

  Widget _buildAddZonesMenu(AppLocalizations l10n, ColorScheme cs, BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: l10n.addZoneTooltip,
      onSelected: (val) {
        if (val == 'cloudflare') _manageCloudflareZonesDialog(l10n, context);
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: 'cloudflare', child: ListTile(leading: const Icon(Icons.cloud_outlined), title: Text(l10n.cloudflare), contentPadding: EdgeInsets.zero)),
      ],
      child: OutlinedButton.icon(
        onPressed: null,
        icon: const Icon(Icons.domain),
        label: Text(l10n.manageZones),
        style: OutlinedButton.styleFrom(disabledForegroundColor: cs.primary, side: BorderSide(color: cs.primary)),
      ),
    );
  }

  void _manageCloudflareZonesDialog(AppLocalizations l10n, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.cloudflareZonesManagement),
        content: SizedBox(
          width: 500,
          child: FutureBuilder<List<RecordModel>>(
            future: Future.wait([
              ApiService.getCloudflareZones(),
              Future.delayed(const Duration(milliseconds: 350)),
            ]).then((results) => results[0] as List<RecordModel>), 
            
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SizedBox(
                  height: 100,
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final zones = snapshot.data ?? [];
              return ListView.builder(
                shrinkWrap: true,
                itemCount: zones.length + 1,
                itemBuilder: (context, index) {
                  if (index == zones.length) {
                    return ListTile(
                      leading: const Icon(Icons.add, color: Colors.green),
                      title: Text(l10n.addNewZone),
                      onTap: () => _editCloudflareZoneDialog(l10n),
                    );
                  }
                  final zone = zones[index];
                  return ListTile(
                    title: Text(zone.getStringValue('zone_name')),
                    subtitle: Text(zone.getStringValue('zone_id')),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.edit, size: 20), onPressed: () => _editCloudflareZoneDialog(l10n, zone: zone)),
                        IconButton(icon: const Icon(Icons.delete, size: 20), onPressed: () => _deleteCloudflareZone(zone.id, zone.getStringValue('zone_name'), l10n, context)),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.close))],
      ),
    );
  }

  void _editCloudflareZoneDialog(AppLocalizations l10n, {RecordModel? zone}) {
    final nameCtrl = TextEditingController(text: zone?.getStringValue('zone_name'));
    final idCtrl = TextEditingController(text: zone?.getStringValue('zone_id'));
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(zone == null ? l10n.addZone : l10n.editZone),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: l10n.domainNameLabel, border: const OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: idCtrl, decoration: InputDecoration(labelText: l10n.cloudflareZoneIdLabel, border: const OutlineInputBorder())),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () async {
              final navigator = Navigator.of(context);
              final body = {'zone_name': nameCtrl.text.trim(), 'zone_id': idCtrl.text.trim()};
              if (zone == null) {
                await ApiConfig.pb.collection('cloudflare_zones').create(body: body);
                await _logAction("Created new domain zone: ${body['zone_name']}", "info");
              } else {
                await ApiConfig.pb.collection('cloudflare_zones').update(zone.id, body: body);
                await _logAction("Updated domain zone: ${body['zone_name']}", "warning");
              }
              if (context.mounted) { 
                Navigator.pop(context); 
                navigator.pop(); 
                _manageCloudflareZonesDialog(l10n, context); 
                _refreshData(); 
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteCloudflareZone(String id, String zoneName, AppLocalizations l10n, BuildContext context) async {
    final navigator = Navigator.of(context);
    await ApiConfig.pb.collection('cloudflare_zones').delete(id);
    await _logAction("Deleted domain zone: $zoneName", "error");
    if (context.mounted) { 
      navigator.pop(); 
      _manageCloudflareZonesDialog(l10n, context); 
      _refreshData(); 
    }
  }

  Widget _buildZoneTree(String zoneName, List<RecordModel> records, ThemeData theme, ColorScheme cs, AppLocalizations l10n, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5))),
      child: ExpansionTile(
        shape: const RoundedRectangleBorder(side: BorderSide.none),
        leading: Icon(Icons.folder_copy_outlined, color: cs.secondary),
        title: Text(zoneName, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Text(l10n.hostnamesLinked(records.length)),
        childrenPadding: EdgeInsets.fromLTRB(isMobile ? 8 : 16, 0, isMobile ? 8 : 16, 16),
        children: records.map((r) => _buildRecordItem(r, theme, cs, l10n)).toList(),
      ),
    );
  }

  Widget _buildRecordItem(RecordModel record, ThemeData theme, ColorScheme cs, AppLocalizations l10n) {
    final providerRecs = record.get<List<RecordModel>>('expand.provider');
    final providerRec = providerRecs.isNotEmpty ? providerRecs.first : null;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(12), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3))),
      child: ListTile(
        title: Text(record.getStringValue('hostname'), style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${l10n.cfIdLabel}: ${record.getStringValue('dns_record_id')} • ${l10n.accountLabel}: ${providerRec?.getStringValue('name') ?? l10n.unknown}"),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => _showRecordDialog(l10n, record: record)),
          IconButton(icon: Icon(Icons.delete_outline, color: cs.error), onPressed: () => _confirmDelete(record, l10n)),
        ]),
      ),
    );
  }

  void _showRecordDialog(AppLocalizations l10n, {RecordModel? record}) {
    final hostCtrl = TextEditingController(text: record?.getStringValue('hostname'));
    final dnsIdCtrl = TextEditingController(text: record?.getStringValue('dns_record_id'));
    String? selProvId = record?.getStringValue('provider');
    String? selZoneId = record?.getStringValue('zone_id');

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(record == null ? l10n.addCloudflareRecord : l10n.editCloudflareRecord),
          content: FutureBuilder(
            future: Future.wait([
              ApiService.getCloudflareProviders(),
              ApiService.getCloudflareZones(),
              Future.delayed(const Duration(milliseconds: 350)),
            ]),
            builder: (context, AsyncSnapshot<List<dynamic>> snap) {
              if (snap.connectionState == ConnectionState.waiting || !snap.hasData) {
                return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
              }

              final providers = snap.data![0] as List<RecordModel>;
              final zones = snap.data![1] as List<RecordModel>;

              return SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  DropdownButtonFormField<String>(
                    initialValue: selProvId,
                    decoration: InputDecoration(labelText: l10n.providerLabel, border: const OutlineInputBorder()),
                    items: providers.map((p) => DropdownMenuItem(value: p.id, child: Text(p.getStringValue('name')))).toList(),
                    onChanged: (v) => setDialogState(() => selProvId = v),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: selZoneId,
                    decoration: InputDecoration(labelText: l10n.zoneLabel, border: const OutlineInputBorder()),
                    items: zones.map((z) => DropdownMenuItem(value: z.id, child: Text(z.getStringValue('zone_name')))).toList(),
                    onChanged: (v) => setDialogState(() => selZoneId = v),
                  ),
                  const SizedBox(height: 16),
                  TextField(controller: hostCtrl, decoration: InputDecoration(labelText: l10n.hostnameLabel, border: const OutlineInputBorder())),
                  const SizedBox(height: 16),
                  TextField(controller: dnsIdCtrl, decoration: InputDecoration(labelText: l10n.dnsRecordIdLabel, border: const OutlineInputBorder())),
                ]),
              );
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
            FilledButton(
              onPressed: () async {
                final navigator = Navigator.of(context);
                final body = {'hostname': hostCtrl.text.trim(), 'zone_id': selZoneId, 'dns_record_id': dnsIdCtrl.text.trim(), 'provider': selProvId};
                if (record == null) {
                  await ApiService.createCloudflareDnsRecord(body);
                  await _logAction("Added DNS record: ${body['hostname']}", "info");
                } else {
                  await ApiService.updateCloudflareDnsRecord(record.id, body);
                  await _logAction("Updated DNS record: ${body['hostname']}", "warning");
                }
                if (mounted) { navigator.pop(); _refreshData(); }
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(RecordModel record, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmDelete),
        content: Text(l10n.deleteRecordConfirmation(record.getStringValue('hostname'))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () async { 
              final navigator = Navigator.of(context);
              final host = record.getStringValue('hostname');
              await ApiService.deleteCloudflareDnsRecord(record.id); 
              await _logAction("Deleted DNS record: $host", "error");
              if (mounted) { navigator.pop(); _refreshData(); } 
            },
            child: Text(l10n.confirmDelete),
          ),
        ],
      ),
    );
  }
}

class TextSection extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  const TextSection({super.key, required this.onPressed, required this.child});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onPressed, child: child);
  }
}