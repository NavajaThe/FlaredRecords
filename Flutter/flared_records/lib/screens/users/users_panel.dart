// lib/screens/users/users_panel.dart

import 'package:flutter/material.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';
import 'package:flared_records/miscellaneous/config/api_config.dart';
import 'package:flared_records/l10n/app_localizations.dart';

class UsersPanel extends StatefulWidget {
  const UsersPanel({super.key});

  @override
  State<UsersPanel> createState() => _UsersPanelState();
}

class _UsersPanelState extends State<UsersPanel> {
  late Future<List<RecordModel>> _usersFuture;
  int _currentUserCount = 0;

  @override
  void initState() {
    super.initState();
    _refreshUsers();
  }

  void _refreshUsers() {
    setState(() {
      _usersFuture = ApiService.getUsers().then((users) {
        _currentUserCount = users.length;
        return users;
      });
    });
  }

  Future<bool> _authenticateAction(AppLocalizations l10n, BuildContext context) async {
    final passwordController = TextEditingController();
    bool authenticated = false;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(l10n.verifyIdentity),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.adminPasswordRequired),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.passwordLabel,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () async {
              try {
                final email = ApiConfig.pb.authStore.record?.getStringValue('email') ?? "";
                // Verify credentials by attempting a re-auth
                await ApiService.login(email, passwordController.text);
                authenticated = true;
                if (context.mounted) Navigator.pop(context);
              } catch (e) {
                if (context.mounted) {
                   ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.invalidCredentials), backgroundColor: Colors.red),
                  );
                }
               
              }
            },
            child: Text(l10n.verify),
          ),
        ],
      ),
    );
    return authenticated;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return LayoutBuilder(builder: (context, constraints) {
      final isMobile = constraints.maxWidth < 600;

      return Padding(
        padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(theme, colorScheme, l10n, isMobile, context),
            const SizedBox(height: 32),
            Expanded(
              child: FutureBuilder<List<RecordModel>>(
                future: _usersFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final users = snapshot.data ?? [];
                  if (users.isEmpty) return Center(child: Text(l10n.noUsersRegistered));

                  return ListView.separated(
                    itemCount: users.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => _buildUserCard(users[index], colorScheme, theme, l10n, context),
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildHeader(ThemeData theme, ColorScheme cs, AppLocalizations l10n, bool isMobile, BuildContext context) {
    final titleSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.usersManagementTitle, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text(l10n.usersManagementSubtitle, style: theme.textTheme.bodyMedium),
      ],
    );

    final actionButton = FilledButton.icon(
      onPressed: () async {
        if (await _authenticateAction(l10n, context) && context.mounted) _showAddUserDialog(l10n, context);
      },
      icon: const Icon(Icons.person_add_outlined),
      label: Text(l10n.registerUser),
    );

    return isMobile
        ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [titleSection, const SizedBox(height: 16), SizedBox(width: double.infinity, child: actionButton)])
        : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [titleSection, actionButton]);
  }

  Widget _buildUserCard(RecordModel user, ColorScheme colorScheme, ThemeData theme, AppLocalizations l10n , BuildContext context) {
    final String name = user.data['name'] ?? l10n.noName;
    final String email = user.data['email'] ?? l10n.noEmail;
    final String initials = name.isNotEmpty ? name.substring(0, 1).toUpperCase() : "?";

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: colorScheme.primaryContainer,
          child: Text(initials, style: TextStyle(color: colorScheme.onPrimaryContainer, fontWeight: FontWeight.bold)),
        ),
        title: Text(name, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Text(email),
        trailing: IconButton(
          icon: Icon(Icons.delete_outline, color: colorScheme.error),
          onPressed: () async {
            if (await _authenticateAction(l10n, context) && context.mounted) _confirmDelete(user, l10n, context);
          },
        ),
      ),
    );
  }

  void _showAddUserDialog(AppLocalizations l10n, BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(l10n.registerNewUser),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: InputDecoration(labelText: l10n.fullNameLabel, border: const OutlineInputBorder())),
              const SizedBox(height: 16),
              TextField(controller: emailController, decoration: InputDecoration(labelText: l10n.emailLabel, border: const OutlineInputBorder())),
              const SizedBox(height: 16),
              TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: l10n.initialPasswordLabel, border: const OutlineInputBorder())),
              const SizedBox(height: 8),
              Text(l10n.newUserNote, style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () async {
              try {
                await ApiService.createUser({
                  'emailVisibility': true,
                  'email': emailController.text.trim(),
                  'password': passwordController.text.trim(),
                  'passwordConfirm': passwordController.text.trim(),
                  'name': nameController.text.trim(),
                  'theme': 'system',
                  'language': 'en',
                });
                if (context.mounted) {
                  Navigator.pop(context);
                  _refreshUsers();
                }
              } catch (e) {
                debugPrint('Registration Error: $e');
              }
            },
            child: Text(l10n.register),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(RecordModel user, AppLocalizations l10n, BuildContext context) {
    if (_currentUserCount <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.cannotDeleteLastUser), backgroundColor: Colors.orange));
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmDelete),
        content: Text(l10n.confirmRemoveUser(user.data['name'] ?? l10n.unknown)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () async {
              try {
                await ApiService.deleteUser(user.id);
                if (context.mounted) {
                  Navigator.pop(context);
                  _refreshUsers();
                }
              } catch (e) {
                debugPrint('Delete Error: $e');
              }
            },
            child: Text(l10n.confirmDelete),
          ),
        ],
      ),
    );
  }
}