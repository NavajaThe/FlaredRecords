// lib/nav/main_layout.dart

import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:flared_records/miscellaneous/app_theme.dart';
import 'package:flared_records/miscellaneous/footer.dart';
import 'package:flared_records/main.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';
import 'package:flared_records/l10n/app_localizations.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key, required this.child});
  final Widget child;

  @override
  MainLayoutState createState() => MainLayoutState();
}

class MainLayoutState extends State<MainLayout> {
  late final ApiService _apiService;
  late final PocketBase _pb;

  @override
  void initState() {
    super.initState();
    _pb = Provider.of<PocketBase>(context, listen: false);
    _apiService = ApiService(_pb);

    if (_pb.authStore.isValid && _pb.authStore.record != null) {
      loadUserSettings();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _pb.authStore.clear();
        if (mounted) context.go('/login');
      });
    }
  }

  Future<void> loadUserSettings() async {
    try {
      final settings = await _apiService.getUserSettings();
      if (!mounted) return;

      final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
      if (settings['theme'] != null) {
        themeProvider.changeThemeMode(_getThemeModeFromString(settings['theme']));
      }

      final String lang = settings['language']?.toString() ?? '';
      if (lang.isNotEmpty) {
        final myApp = MyApp.of(context);
        if (myApp != null) {
          (myApp as dynamic).changesLocale(Locale(lang));
        }
      }
    } catch (e) {
      if (mounted) {
        _pb.authStore.clear();
        context.go('/login');
      }
    }
  }

  String _getGravatarUrl(String email) {
    final cleanEmail = email.trim().toLowerCase();
    final bytes = utf8.encode(cleanEmail);
    final hash = sha256.convert(bytes).toString();
    return 'https://www.gravatar.com/avatar/$hash?s=200&d=identicon';
  }

  ThemeMode _getThemeModeFromString(String? theme) {
    switch (theme?.toLowerCase()) {
      case 'dark': return ThemeMode.dark;
      case 'light': return ThemeMode.light;
      default: return ThemeMode.system;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_pb.authStore.isValid) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final userRecord = _pb.authStore.record;
    final userEmail = userRecord?.getStringValue('email') ?? "";
    final String currentLocation = GoRouterState.of(context).uri.toString();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Icon(Icons.cloud_circle),
                const SizedBox(width: 8),
                Text(l10n.appTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            elevation: 0,
            centerTitle: false,
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            actions: [
              if (!isMobile) _buildDesktopNav(l10n, colorScheme),
              _buildUserMenu(true, userEmail, l10n, themeProvider, colorScheme),
              const SizedBox(width: 8),
            ],
          ),
          drawer: isMobile ? _buildDrawer(true, userEmail, l10n, theme) : null,
          body: Column(
            children: [
              Expanded(
                child: RepaintBoundary(
                  child: Container(
                    color: colorScheme.surface,
                    child: SelectionArea(
                      child: KeyedSubtree(
                        key: ValueKey(currentLocation),
                        child: widget.child,
                      ),
                    ),
                  ),
                ),
              ),
              const RepaintBoundary(child: Footer()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDesktopNav(AppLocalizations l10n, ColorScheme colorScheme) {
    final navStyle = TextButton.styleFrom(
      foregroundColor: colorScheme.onPrimary,
      padding: const EdgeInsets.symmetric(horizontal: 16),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _navButton(navStyle, '/', l10n.dashboard),
        _navButton(navStyle, '/records', l10n.dnsRecordsTitle),
        _navButton(navStyle, '/providers', l10n.dnsProviders),
        _navButton(navStyle, '/logs', l10n.logsTitle),
        _navButton(navStyle, '/users', l10n.users),
      ],
    );
  }

  Widget _navButton(ButtonStyle style, String path, String label) {
    return TextButton(
      style: style,
      onPressed: () => context.go(path),
      child: Text(label),
    );
  }

  Widget _buildDrawer(bool isLoggedIn, String email, AppLocalizations l10n, ThemeData theme) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: theme.colorScheme.primary),
            currentAccountPicture: CircleAvatar(
              backgroundColor: theme.colorScheme.onPrimary,
              backgroundImage: email.isNotEmpty ? NetworkImage(_getGravatarUrl(email)) : null,
              child: email.isEmpty ? Icon(Icons.person, color: theme.colorScheme.primary) : null,
            ),
            accountName: Text(l10n.appTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: Text(email.isNotEmpty ? email : l10n.notLoggedIn),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _drawerTile(Icons.dashboard_outlined, l10n.dashboard, '/', context),
                _drawerTile(Icons.dns_outlined, l10n.dnsRecordsTitle, '/records', context),
                _drawerTile(Icons.cloud_outlined, l10n.dnsProviders, '/providers', context),
                _drawerTile(Icons.list_alt_outlined, l10n.logsTitle, '/logs', context),
                _drawerTile(Icons.people_outline, l10n.users, '/users', context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerTile(IconData icon, String title, String path, BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        context.go(path);
      },
    );
  }

  Widget _buildUserMenu(bool isLoggedIn, String email, AppLocalizations l10n, ThemeProvider tp, ColorScheme colorScheme) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 45),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: CircleAvatar(
          radius: 16,
          backgroundColor: colorScheme.onPrimary.withValues(alpha: 0.2),
          backgroundImage: (isLoggedIn && email.isNotEmpty) ? NetworkImage(_getGravatarUrl(email)) : null,
          child: (!isLoggedIn || email.isEmpty) ? Icon(Icons.person, color: colorScheme.onPrimary, size: 20) : null,
        ),
      ),
      onSelected: (value) async {
        if (value == 'logout') {
          _pb.authStore.clear();
          if (mounted) context.go('/login');
        } else if (value == 'profile') {
          context.go('/profile');
        }
      },
      itemBuilder: (context) => [
        if (isLoggedIn) ...[
          PopupMenuItem(
            value: 'profile',
            child: ListTile(
              leading: const Icon(Icons.manage_accounts_outlined),
              title: Text(l10n.editProfile),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 'theme',
            child: ListTile(
              leading: const Icon(Icons.palette_outlined),
              title: Text(l10n.selectTheme),
              contentPadding: EdgeInsets.zero,
            ),
            onTap: () {
              if (mounted) _showThemeDialog(context, tp, l10n);
            },
          ),
          PopupMenuItem(
            value: 'lang',
            child: ListTile(
              leading: const Icon(Icons.language),
              title: Text(l10n.selectLanguage),
              contentPadding: EdgeInsets.zero,
            ),
            onTap: () {
              if (mounted) _showLanguageDialog(context, l10n);
            },
          ),
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 'logout',
            child: ListTile(
              leading: Icon(Icons.logout, color: colorScheme.error),
              title: Text(l10n.logout, style: TextStyle(color: colorScheme.error)),
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ] else
          PopupMenuItem(value: 'login', child: Text(l10n.login)),
      ],
    );
  }

  void _showThemeDialog(BuildContext context, ThemeProvider tp, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.selectThemeMode),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(l10n.lightTheme),
              onTap: () async {
                tp.changeThemeMode(ThemeMode.light);
                if (_pb.authStore.isValid && _pb.authStore.record != null) {
                  await _apiService.updateUserSettings(_pb.authStore.record!.id, {'theme': 'light'});
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
            ListTile(
              title: Text(l10n.darkTheme),
              onTap: () async {
                tp.changeThemeMode(ThemeMode.dark);
                if (_pb.authStore.isValid && _pb.authStore.record != null) {
                  await _apiService.updateUserSettings(_pb.authStore.record!.id, {'theme': 'dark'});
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
            ListTile(
              title: Text(l10n.systemDefault),
              onTap: () async {
                tp.changeThemeMode(ThemeMode.system);
                if (_pb.authStore.isValid && _pb.authStore.record != null) {
                  await _apiService.updateUserSettings(_pb.authStore.record!.id, {'theme': 'system'});
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppLocalizations l10n) {
    String searchQuery = "";

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final languages = [
              {'name': 'English', 'code': 'en'},
              {'name': 'Español', 'code': 'es'},
            ];

            final filteredLanguages = languages
                .where((lang) => lang['name']!.toLowerCase().contains(searchQuery.toLowerCase()))
                .toList();

            return AlertDialog(
              title: Text(l10n.selectLanguage),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: l10n.searchLanguageHint,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onChanged: (val) {
                        setDialogState(() {
                          searchQuery = val;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.4,
                      ),
                      child: filteredLanguages.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(l10n.noLanguagesFound),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: filteredLanguages.length,
                              itemBuilder: (context, index) {
                                final lang = filteredLanguages[index];
                                return ListTile(
                                  title: Text(lang['name']!),
                                  onTap: () async {
                                    if (mounted) {
                                      final myApp = MyApp.of(context);
                                      if (myApp != null) {
                                        (myApp as dynamic).changesLocale(Locale(lang['code']!));
                                      }
                                    }
                                    if (_pb.authStore.isValid && _pb.authStore.record != null) {
                                      await _apiService.updateUserSettings(
                                        _pb.authStore.record!.id,
                                        {'language': lang['code']!},
                                      );
                                    }
                                    if (ctx.mounted) Navigator.pop(ctx);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}