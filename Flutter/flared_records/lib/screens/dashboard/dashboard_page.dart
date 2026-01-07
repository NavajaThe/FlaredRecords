// lib/screens/dashboard/dashboard_page.dart

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';
import 'package:flared_records/miscellaneous/config/api_config.dart';
import 'package:flared_records/l10n/app_localizations.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<List<RecordModel>> _recordsFuture;
  RecordModel? _systemConfig;
  late Timer _clockTimer;
  String _currentTime = "";

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
    _startClock();
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    super.dispose();
  }

  void _startClock() {
    _currentTime = DateFormat('HH:mm:ss').format(DateTime.now());
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _currentTime = DateFormat('HH:mm:ss').format(DateTime.now()));
    });
  }

  void _loadDashboardData() async {
    if (!ApiConfig.pb.authStore.isValid) return;

    try {
      _recordsFuture = ApiService.getCloudflareDnsRecords();
      _systemConfig = await ApiService.getSystemConfig();
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint("Dashboard data fetch failed: $e");
      if (e.toString().contains('404') || e.toString().contains('401')) {
         ApiConfig.pb.authStore.clear();
      }
    }
  }

  Future<void> _logAction(String message, String level) async {
    try {
      final user = ApiConfig.pb.authStore.record;
      final email = user?.getStringValue('email') ?? "unknown";
      
      await ApiService.createLog({
        "level": level,
        "message": "[$email] $message",
        "service": "Dashboard UI",
      });
    } catch (e) {
      debugPrint("Log error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        
        return SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 16 : 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(theme, colorScheme, l10n, isMobile, context),
              const SizedBox(height: 32),
              _buildConfigCards(theme, colorScheme, l10n, isMobile, constraints),
              const SizedBox(height: 32),
              Text(
                l10n.activeMonitoring, 
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildList(theme, colorScheme, l10n),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(ThemeData theme, ColorScheme colorScheme, AppLocalizations l10n, bool isMobile, BuildContext context) {
    final running = _systemConfig?.getBoolValue('running') ?? false;
    
    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start, 
      children: [
        Row(
          children: [
            Text(
              l10n.dashboard, 
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold, 
                fontSize: isMobile ? 24 : 32,
              ),
            ),
            const SizedBox(width: 16),
            _badgeFlag(running, colorScheme, theme, l10n),
          ],
        ),
        Text(
          '${l10n.systemTime}: $_currentTime', 
          style: theme.textTheme.bodyMedium?.copyWith(
            fontFamily: 'monospace', 
            color: colorScheme.onSurfaceVariant, 
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );

    final actions = Wrap(
      spacing: 16, 
      runSpacing: 16, 
      children: [
        IconButton.filledTonal(
          onPressed: () async {
            final items = await _recordsFuture;
            _handleUpdate(items.map((r) => r.id).toList(), "All Cloudflare Providers");
          },
          icon: const Icon(Icons.sync),
          tooltip: l10n.syncAll,
        ),
        Row(
          mainAxisSize: MainAxisSize.min, 
          children: [
            Text(
              running ? l10n.serviceActive : l10n.servicePaused, 
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold, 
                color: colorScheme.onSurface,
              ),
            ),
            Switch(
              value: running,
              onChanged: (v) async {
                final messenger = ScaffoldMessenger.of(context);
                
                if (_systemConfig != null) {
                  if (v) {
                    final records = await _recordsFuture;
                    final providers = await ApiService.getCloudflareProviders();

                    if (records.isEmpty || providers.isEmpty) {
                      messenger.showSnackBar(
                        const SnackBar(
                          content: Text("Cannot enable service: Add at least one provider and one DNS record first."),
                          backgroundColor: Colors.orange,
                        ),
                      );
                      return;
                    }
                  }

                  await ApiService.updateSystemConfig(_systemConfig!.id, {'running': v});
                  await _logAction("Toggled service: ${v ? 'ON' : 'OFF'}", "info");
                  _loadDashboardData();
                }
              },
              activeThumbColor: colorScheme.primary,
            ),
          ],
        ),
        FilledButton.icon(
          onPressed: () {
            context.go('/records');
          }, 
          icon: const Icon(Icons.add), 
          label: Text(l10n.addRecord),
        ),
      ],
    );

    return isMobile 
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start, 
            children: [
              info, 
              const SizedBox(height: 24), 
              actions,
            ],
          ) 
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, 
            children: [
              info, 
              actions,
            ],
          );
  }

  Widget _badgeFlag(bool active, ColorScheme colorScheme, ThemeData theme, AppLocalizations l10n) {
    final color = active ? colorScheme.primary : colorScheme.error;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1), 
        borderRadius: BorderRadius.circular(20), 
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Container(
            width: 8, 
            height: 8, 
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            active ? l10n.online : l10n.stopped, 
            style: theme.textTheme.labelSmall?.copyWith(
              color: color, 
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfigCards(ThemeData theme, ColorScheme colorScheme, AppLocalizations l10n, bool isMobile, BoxConstraints constraints) {
    final intVal = _systemConfig?.getStringValue('time_check_internet') ?? "0";
    final apiVal = _systemConfig?.getStringValue('time_check_api') ?? "0";
    final cardW = isMobile ? double.infinity : (constraints.maxWidth - 64) / 2;

    return Wrap(
      spacing: 16, 
      runSpacing: 16, 
      children: [
        SizedBox(
          width: cardW, 
          child: _card(
            l10n.internetCheck, 
            l10n.everyMinutes(intVal), 
            Icons.wifi_tethering, 
            () => _showIntDialog("time_check_internet", int.tryParse(intVal) ?? 0, l10n), 
            colorScheme, 
            theme,
          ),
        ),
        SizedBox(
          width: cardW, 
          child: _card(
            l10n.apiPushSync, 
            l10n.everyMinutes(apiVal), 
            Icons.sync_alt, 
            () => _showIntDialog("time_check_api", int.tryParse(apiVal) ?? 0, l10n), 
            colorScheme, 
            theme,
          ),
        ),
      ],
    );
  }

  Widget _card(String t, String v, IconData i, VoidCallback tap, ColorScheme cs, ThemeData th) {
    return InkWell(
      onTap: tap, 
      borderRadius: BorderRadius.circular(16), 
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cs.surfaceContainerLow, 
          borderRadius: BorderRadius.circular(16), 
          border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: cs.secondaryContainer, 
              child: Icon(i, color: cs.onSecondaryContainer),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                Text(
                  t, 
                  style: th.textTheme.labelLarge?.copyWith(color: cs.onSurfaceVariant),
                ), 
                Text(
                  v, 
                  style: th.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Spacer(),
            Icon(Icons.edit_outlined, size: 18, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _buildList(ThemeData theme, ColorScheme colorScheme, AppLocalizations l10n) {
    return FutureBuilder<List<RecordModel>>(
      future: _recordsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        final items = snapshot.data ?? [];
        if (items.isEmpty) return Center(child: Text(l10n.noRecordsFound));
        
        final Map<String, List<RecordModel>> groupedRecords = {};
        for (var r in items) {
          // FIX: defaultValue is not a valid parameter. Using ?? operator instead.
          final provRecs = r.get<List<RecordModel>>('expand.provider');
          final provRec = provRecs.isNotEmpty ? provRecs.first : null;
          final provName = provRec?.getStringValue('name') ?? l10n.unknown;
          groupedRecords.putIfAbsent(provName, () => []).add(r);
        }

        final fallback = _systemConfig?.getStringValue('current_ip') ?? l10n.noIp;

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: groupedRecords.length,
          itemBuilder: (context, index) {
            String providerName = groupedRecords.keys.elementAt(index);
            List<RecordModel> records = groupedRecords[providerName]!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        providerName.toUpperCase(),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _handleUpdate(
                          records.map((r) => r.id).toList(), 
                          providerName
                        ),
                        icon: const Icon(Icons.sync, size: 16),
                        label: const Text("Sync Provider"),
                        style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                      ),
                    ],
                  ),
                ),
                ...records.map((r) {
                   // FIX: defaultValue removed. Logic handled by ?? [].
                   final zoneRecs = r.get<List<RecordModel>>('expand.zone_id');
                   final zoneRec = zoneRecs.isNotEmpty ? zoneRecs.first : null;
                   final zoneName = zoneRec?.getStringValue('zone_name') ?? l10n.unknown;
                   
                   return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLow, 
                        borderRadius: BorderRadius.circular(16), 
                        border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
                      ),
                      child: ListTile(
                        leading: _badge(true, colorScheme),
                        title: Text(
                          r.getStringValue('hostname'), 
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "$zoneName • ${r.getStringValue('content').isEmpty ? fallback : r.getStringValue('content')}",
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.sync, color: colorScheme.primary), 
                          onPressed: () => _handleUpdate([r.id], r.getStringValue('hostname')),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 16),
              ],
            );
          },
        );
      },
    );
  }

  Widget _badge(bool on, ColorScheme cs) {
    return Container(
      width: 12, 
      height: 12, 
      decoration: BoxDecoration(
        color: on ? cs.primary : cs.error, 
        shape: BoxShape.circle, 
        boxShadow: [
          BoxShadow(
            color: (on ? cs.primary : cs.error).withValues(alpha: 0.4), 
            blurRadius: 4, 
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }

  void _showIntDialog(String f, int v, AppLocalizations l10n) {
    final c = TextEditingController(text: v.toString());
    
    showDialog(
      context: context, 
      builder: (ctx) => AlertDialog(
        title: Text(l10n.updateInterval),
        content: TextField(
          controller: c, 
          keyboardType: TextInputType.number, 
          decoration: InputDecoration(
            labelText: l10n.minutes, 
            suffixText: "min",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx), 
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              if (_systemConfig != null) {
                await ApiService.updateSystemConfig(_systemConfig!.id, {f: int.parse(c.text)});
                await _logAction("Updated $f to ${c.text}", "warning");
                _loadDashboardData();
                if (ctx.mounted) Navigator.pop(ctx);
              }
            }, 
            child: Text(l10n.update),
          ),
        ],
      ),
    );
  }

  Future<void> _handleUpdate(List<String> ids, String targetLabel) async {
    try {
      await ApiConfig.pb.send(
        '/api/ip/update', 
        method: 'POST', 
        body: {'record_ids': ids}, 
        headers: {'Content-Type': 'application/json'},
      );
      
      await _logAction("Manual sync triggered for: $targetLabel (${ids.length} records)", "info");
      _loadDashboardData();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sync complete for $targetLabel!"), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
    }
  }
}