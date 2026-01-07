// lib/screens/providers/providers_panel.dart

import 'package:flutter/material.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:flared_records/l10n/app_localizations.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';
import 'package:flared_records/miscellaneous/config/api_config.dart';

class ProvidersPanel extends StatefulWidget {
  const ProvidersPanel({super.key});

  @override
  State<ProvidersPanel> createState() => _ProvidersPanelState();
}

class _ProvidersPanelState extends State<ProvidersPanel> {
  late Future<List<RecordModel>> _providersFuture;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    setState(() {
      _providersFuture = ApiService.getCloudflareProviders();
    });
  }

  Future<void> _logAction(String message, String level) async {
    try {
      final user = ApiConfig.pb.authStore.record;
      final email = user?.getStringValue('email') ?? "unknown";
      await ApiService.createLog({
        "level": level,
        "message": "[$email] $message",
        "service": "Providers Panel",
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
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16.0 : 24.0,
            vertical: 16.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(l10n, theme, colorScheme, isMobile),
              const SizedBox(height: 32),
              Expanded(
                child: FutureBuilder<List<RecordModel>>(
                  future: _providersFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    
                    final providers = snapshot.data ?? [];
                    if (providers.isEmpty) return _buildEmptyState(l10n, colorScheme);

                    final Map<String, List<RecordModel>> groupedByKind = {};
                    for (var p in providers) {
                      final kind = p.getStringValue('kind').toUpperCase();
                      groupedByKind.putIfAbsent(kind, () => []).add(p);
                    }

                    return ListView(
                      children: groupedByKind.keys.map((kind) {
                        return _buildKindSection(kind, groupedByKind[kind]!, theme, colorScheme, l10n);
                      }).toList(),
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

  Widget _buildHeader(AppLocalizations l10n, ThemeData theme, ColorScheme colorScheme, bool isMobile) {
    final titleSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.dnsProviders,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        Text(
          l10n.dnsProvidersSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );

    final actionButton = FilledButton.icon(
      onPressed: () => _showProviderDialog(l10n),
      icon: const Icon(Icons.add, size: 20),
      label: Text(l10n.addProvider),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleSection,
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: actionButton),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        titleSection,
        actionButton,
      ],
    );
  }

  Widget _buildKindSection(String kind, List<RecordModel> items, ThemeData theme, ColorScheme cs, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 4.0),
          child: Text(
            kind,
            style: theme.textTheme.labelLarge?.copyWith(
              color: cs.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
        ...items.map((p) => Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: _buildProviderCard(p, cs, theme, l10n),
        )),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildProviderCard(RecordModel record, ColorScheme cs, ThemeData theme, AppLocalizations l10n) {
    final bool isProxied = record.getBoolValue('proxied');

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: cs.primaryContainer,
          child: Icon(Icons.account_balance_wallet_outlined, color: cs.onPrimaryContainer),
        ),
        title: Text(record.getStringValue('name'), style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${record.getStringValue('api_email')} • ${l10n.proxyLabel}: ${isProxied ? l10n.onLabel : l10n.offLabel}"),
        trailing: PopupMenuButton<String>(
          onSelected: (val) {
            if (val == 'edit') _showProviderDialog(l10n, provider: record);
            if (val == 'delete') _confirmDelete(record, l10n);
          },
          itemBuilder: (ctx) => [
            PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
            PopupMenuItem(value: 'delete', child: Text(l10n.delete, style: TextStyle(color: cs.error))),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n, ColorScheme cs) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.dns_outlined, size: 64, color: cs.outlineVariant),
          const SizedBox(height: 16),
          Text(l10n.noProvidersFound),
        ],
      ),
    );
  }

  void _showProviderDialog(AppLocalizations l10n, {RecordModel? provider}) {
    final nameController = TextEditingController(text: provider?.getStringValue('name'));
    final emailController = TextEditingController(text: provider?.getStringValue('api_email'));
    final keyController = TextEditingController(text: provider?.getStringValue('api_key'));
    bool isProxied = provider?.getBoolValue('proxied') ?? false;
    String? selectedKind = provider?.getStringValue('kind');

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          final width = MediaQuery.of(context).size.width;
          
          return AlertDialog(
            title: Text(provider == null ? l10n.addProvider : l10n.editProvider),
            content: SizedBox(
              width: width > 500 ? 400 : width * 0.9,
              child: FutureBuilder(
                future: Future.wait([
                  ApiService.getSupportedProviders(),
                  Future.delayed(const Duration(milliseconds: 350)),
                ]),
                builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting || !snapshot.hasData) {
                    return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
                  }
                  
                  final options = snapshot.data![0] as List<RecordModel>;
                  
                  if (selectedKind == null && options.isNotEmpty) {
                    selectedKind = options.first.getStringValue('provider_name').toLowerCase();
                  }

                  return SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: selectedKind,
                          decoration: InputDecoration(labelText: l10n.providerTypeLabel, border: const OutlineInputBorder()),
                          items: options.map((rec) {
                            final name = rec.getStringValue('provider_name');
                            return DropdownMenuItem(value: name.toLowerCase(), child: Text(name));
                          }).toList(),
                          onChanged: (val) => setDialogState(() => selectedKind = val),
                        ),
                        const SizedBox(height: 16),
                        TextField(controller: nameController, decoration: InputDecoration(labelText: l10n.accountNameLabel, border: const OutlineInputBorder())),
                        const SizedBox(height: 16),
                        TextField(controller: emailController, decoration: InputDecoration(labelText: l10n.apiEmailLabel, border: const OutlineInputBorder())),
                        const SizedBox(height: 16),
                        TextField(controller: keyController, obscureText: true, decoration: InputDecoration(labelText: l10n.apiKeyLabel, border: const OutlineInputBorder())),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          title: Text(l10n.defaultProxyLabel),
                          value: isProxied,
                          onChanged: (val) => setDialogState(() => isProxied = val),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
              FilledButton(
                onPressed: () async {
                  final body = {
                    'name': nameController.text.trim(),
                    'api_email': emailController.text.trim(),
                    'api_key': keyController.text.trim(),
                    'proxied': isProxied,
                    'kind': selectedKind,
                  };

                  final navigator = Navigator.of(ctx);

                  if (provider == null) {
                    await ApiConfig.pb.collection('cloudflare_providers').create(body: body);
                    await _logAction("Added new provider account: ${body['name']} (${body['kind']})", "info");
                  } else {
                    await ApiConfig.pb.collection('cloudflare_providers').update(provider.id, body: body);
                    await _logAction("Updated provider account: ${body['name']}", "warning");
                  }
                  
                  if (!mounted) return;
                  navigator.pop();
                  _refreshData();
                },
                child: Text(l10n.save),
              ),
            ],
          );
        },
      ),
    );
  }

  void _confirmDelete(RecordModel provider, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.confirmDelete),
        content: Text(l10n.deleteProviderConfirmation(provider.getStringValue('name'))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () async {
              final name = provider.getStringValue('name');
              final navigator = Navigator.of(ctx);

              await ApiConfig.pb.collection('cloudflare_providers').delete(provider.id);
              await _logAction("Deleted provider account: $name", "error");
              
              if (!mounted) return;
              navigator.pop();
              _refreshData();
            },
            child: Text(l10n.confirmDelete),
          ),
        ],
      ),
    );
  }
}