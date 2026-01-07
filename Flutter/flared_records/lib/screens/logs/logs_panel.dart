// lib/screens/logs/logs_panel.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';
import 'package:flared_records/l10n/app_localizations.dart';

class LogsPanel extends StatefulWidget {
  const LogsPanel({super.key});

  @override
  State<LogsPanel> createState() => _LogsPanelState();
}

class _LogsPanelState extends State<LogsPanel> {
  final List<RecordModel> _logs = [];
  final Set<String> _selectedIds = {}; 
  final ScrollController _scrollController = ScrollController();
  
  int _currentPage = 1;
  bool _isLoading = false;
  bool _hasMore = true;
  String _searchQuery = "";
  String? _selectedLevel;

  @override
  void initState() {
    super.initState();
    _fetchLogs(reset: true);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoading && _hasMore) {
        _fetchLogs();
      }
    }
  }

  Future<void> _fetchLogs({bool reset = false}) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    if (reset) {
      _currentPage = 1;
      _logs.clear();
      _hasMore = true;
    }

    List<String> conditions = [];
    if (_searchQuery.isNotEmpty) {
      conditions.add('message ~ "$_searchQuery"');
    }
    if (_selectedLevel != null) {
      conditions.add('level = "$_selectedLevel"');
    }
    final filter = conditions.isEmpty ? null : conditions.join(" && ");

    try {
      final result = await ApiService.getLogsPaged(
        page: _currentPage,
        filter: filter,
      );

      if (mounted) {
        setState(() {
          _logs.addAll(result.items);
          _currentPage++;
          _hasMore = _logs.length < result.totalItems;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _copyToClipboard(AppLocalizations l10n) {
    final selectedLogs = _logs.where((log) => _selectedIds.contains(log.id)).toList();
    
    // Sort by creation time for the text block using updated getter
    selectedLogs.sort((a, b) => 
        a.get<String>('created').compareTo(b.get<String>('created')));

    final String buffer = selectedLogs.map((log) {
      final date = log.get<String>('created').substring(0, 19);
      final level = log.getStringValue('level').toUpperCase();
      final service = log.getStringValue('service');
      final message = log.getStringValue('message');
      return "[$date] [$level] [$service] $message";
    }).join("\n");

    Clipboard.setData(ClipboardData(text: buffer)).then((_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.logsCopiedToClipboard(selectedLogs.length)),
            behavior: SnackBarBehavior.floating,
          ),
        );
        setState(() => _selectedIds.clear());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 700;

        return Padding(
          padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(theme, colorScheme, l10n, isMobile),
              const SizedBox(height: 24),
              _buildFilters(colorScheme, l10n),
              if (_selectedIds.isNotEmpty) _buildSelectionToolbar(l10n, colorScheme),
              const SizedBox(height: 16),
              Expanded(
                child: _logs.isEmpty && !_isLoading
                    ? Center(child: Text(l10n.noLogsFound))
                    : ListView.builder(
                        controller: _scrollController,
                        itemCount: _logs.length + (_hasMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == _logs.length) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          return _buildLogCard(_logs[index], colorScheme, theme, l10n);
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSelectionToolbar(AppLocalizations l10n, ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Card(
        color: cs.secondaryContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.check_circle, color: cs.onSecondaryContainer, size: 20),
              const SizedBox(width: 12),
              Text(
                l10n.logsSelectedCount(_selectedIds.length),
                style: TextStyle(color: cs.onSecondaryContainer, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => setState(() => _selectedIds.clear()), 
                child: Text(
                  l10n.cancel,
                  style: TextStyle(color: cs.onSecondaryContainer),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: () => _copyToClipboard(l10n),
                icon: const Icon(Icons.copy_all, size: 18),
                label: Text(l10n.copySelected),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, ColorScheme colorScheme, AppLocalizations l10n, bool isMobile) {
    final titleSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.logsTitle, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text(l10n.logsSubtitle, style: theme.textTheme.bodyMedium),
      ],
    );

    final searchSection = SizedBox(
      width: isMobile ? double.infinity : 350,
      child: SearchBar(
        hintText: l10n.searchLogsHint,
        leading: const Icon(Icons.search),
        onChanged: (value) {
          _searchQuery = value;
          _fetchLogs(reset: true);
        },
        elevation: WidgetStateProperty.all(0),
        backgroundColor: WidgetStateProperty.all(colorScheme.surfaceContainerHigh),
        side: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return BorderSide(color: colorScheme.primary, width: 2.0);
          }
          return BorderSide(color: colorScheme.outlineVariant, width: 1.0);
        }),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );

    return isMobile
        ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            titleSection,
            const SizedBox(height: 16),
            searchSection,
          ])
        : Row(children: [
            Expanded(child: titleSection),
            searchSection,
          ]);
  }

  Widget _buildFilters(ColorScheme colorScheme, AppLocalizations l10n) {
    final levels = ['info', 'success', 'warning', 'error'];
    return Wrap(
      spacing: 8,
      children: levels.map((level) {
        return FilterChip(
          label: Text(level.toUpperCase()),
          selected: _selectedLevel == level,
          onSelected: (selected) {
            setState(() {
              _selectedLevel = selected ? level : null;
              _fetchLogs(reset: true);
            });
          },
        );
      }).toList(),
    );
  }

  Widget _buildLogCard(RecordModel log, ColorScheme colorScheme, ThemeData theme, AppLocalizations l10n) {
    final bool isSelected = _selectedIds.contains(log.id);
    final String level = log.getStringValue('level', 'info');
    final Color levelColor = _getLevelColor(level);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? colorScheme.primaryContainer.withValues(alpha: 0.3) : colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? colorScheme.primary : colorScheme.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: CheckboxListTile(
        value: isSelected,
        onChanged: (val) {
          setState(() {
            if (val == true) {
              _selectedIds.add(log.id);
            } else {
              _selectedIds.remove(log.id);
            }
          });
        },
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(log.getStringValue('message')),
        subtitle: Text("${log.get<String>('created').substring(0, 16)} • ${log.getStringValue('service')}"),
        secondary: Icon(_getLevelIcon(level), color: levelColor),
      ),
    );
  }

  Color _getLevelColor(String level) {
    switch (level) {
      case 'success': return Colors.green;
      case 'warning': return Colors.orange;
      case 'error': return Colors.red;
      default: return Colors.blue;
    }
  }

  IconData _getLevelIcon(String level) {
    switch (level) {
      case 'success': return Icons.check_circle_outline;
      case 'warning': return Icons.warning_amber_rounded;
      case 'error': return Icons.error_outline;
      default: return Icons.info_outline;
    }
  }
}