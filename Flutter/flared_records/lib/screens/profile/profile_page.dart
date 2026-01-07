// lib/screens/profile/profile_page.dart

import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flared_records/miscellaneous/config/api_config.dart';
import 'package:flared_records/l10n/app_localizations.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  late String _email;
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    final user = ApiConfig.pb.authStore.record;
    _nameController =
        TextEditingController(text: user?.getStringValue('name') ?? "");
    _email = user?.getStringValue('email') ?? "";
  }

  @override
  void dispose() {
    _nameController.dispose();
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _getGravatarUrl(String email) {
    final cleanEmail = email.trim().toLowerCase();
    final bytes = utf8.encode(cleanEmail);
    final hash = sha256.convert(bytes).toString();
    return 'https://www.gravatar.com/avatar/$hash?s=200&d=404';
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);

    setState(() => _isLoading = true);

    try {
      final user = ApiConfig.pb.authStore.record;
      if (user == null) return;

      bool passwordChanged = _newPasswordController.text.isNotEmpty;

      await ApiService.updateUserNickname(user.id, _nameController.text.trim());

      if (passwordChanged) {
        await ApiService.updateUserPassword(
          user.id,
          _oldPasswordController.text,
          _newPasswordController.text,
          _confirmPasswordController.text,
        );
      }

      if (!mounted) return;

      if (passwordChanged) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text(l10n.passwordChangedLogout),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 3),
          ),
        );

        ApiConfig.pb.authStore.clear();

        await Future.delayed(const Duration(seconds: 2));
        if (!mounted) return;
        router.go('/login');
      } else {
        scaffoldMessenger.showSnackBar(
          SnackBar(content: Text(l10n.profileUpdated)),
        );
      }
    } catch (e) {
      if (!mounted) return;
      scaffoldMessenger.showSnackBar(
        SnackBar(
            content: Text("${l10n.errorTitle}: ${e.toString()}"),
            backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildAvatar(colorScheme),
                const SizedBox(height: 32),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.accountSettings,
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 24),
                        _buildTextField(l10n.emailLabel, Icons.email_outlined,
                            initialValue: _email,
                            readOnly: true,
                            colorScheme: colorScheme),
                        const SizedBox(height: 16),
                        _buildTextField(l10n.nicknameLabel, Icons.person_outline,
                            controller: _nameController,
                            validator: (v) => (v == null || v.isEmpty)
                                ? l10n.nicknameRequired
                                : null),
                        const Padding(
                            padding: EdgeInsets.symmetric(vertical: 24.0),
                            child: Divider()),
                        Text(l10n.security,
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        _buildTextField(
                            l10n.currentPasswordLabel, Icons.lock_outline,
                            controller: _oldPasswordController,
                            isPassword: true),
                        const SizedBox(height: 16),
                        _buildTextField(
                            l10n.newPasswordLabel, Icons.lock_reset,
                            controller: _newPasswordController,
                            isPassword: true),
                        const SizedBox(height: 16),
                        _buildTextField(
                            l10n.confirmNewPasswordLabel, Icons.lock_reset,
                            controller: _confirmPasswordController,
                            isPassword: true,
                            validator: (v) => (v != _newPasswordController.text)
                                ? l10n.passwordsDoNotMatch
                                : null),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _isLoading ? null : _updateProfile,
                            icon: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2))
                                : const Icon(Icons.save_outlined),
                            label: Text(l10n.saveChanges),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon,
      {TextEditingController? controller,
      String? initialValue,
      bool readOnly = false,
      bool isPassword = false,
      String? Function(String?)? validator,
      ColorScheme? colorScheme}) {
    return TextFormField(
      controller: controller,
      initialValue: initialValue,
      readOnly: readOnly,
      obscureText: isPassword && !_isPasswordVisible,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
        filled: readOnly,
        fillColor: readOnly
            ? colorScheme?.surfaceContainerHighest.withValues(alpha: 0.3)
            : null,
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(_isPasswordVisible
                    ? Icons.visibility_off
                    : Icons.visibility),
                onPressed: () =>
                    setState(() => _isPasswordVisible = !_isPasswordVisible),
              )
            : null,
      ),
      validator: validator,
    );
  }

  Widget _buildAvatar(ColorScheme cs) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundColor: cs.primaryContainer,
          child: ClipOval(
            child: Image.network(
              _getGravatarUrl(_email),
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.person, size: 60, color: cs.onPrimaryContainer),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: CircleAvatar(
            backgroundColor: cs.primary,
            radius: 18,
            child: Icon(Icons.verified_user, color: cs.onPrimary, size: 18),
          ),
        ),
      ],
    );
  }
}