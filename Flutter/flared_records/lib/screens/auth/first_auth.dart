// lib/screens/auth/first_auth.dart

import 'package:flutter/material.dart';
import 'package:flared_records/miscellaneous/services/api_service.dart';
import 'package:flared_records/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class FirstAuthPage extends StatefulWidget {
  const FirstAuthPage({super.key});

  @override
  State<FirstAuthPage> createState() => _FirstAuthPageState();
}

class _FirstAuthPageState extends State<FirstAuthPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    emailController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _registerUser(AppLocalizations l10n) async {
    if (_formKey.currentState!.validate() && !_isLoading) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      try {
        final email = emailController.text.trim();
        final name = usernameController.text.trim();

        await ApiService.createUser({
          'emailVisibility': true,
          'email': email,
          'password': passwordController.text.trim(),
          'passwordConfirm': passwordController.text.trim(),
          'name': name,
          'theme': 'system',
          'language': 'en',
        });

        await ApiService.login(email, passwordController.text);

        await ApiService.createLog({
          "level": "info",
          "message": "[$email] Initial system setup completed. Admin account created.",
          "service": "Auth Service",
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.adminAccountCreated)),
          );
          
          context.go('/'); 
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _errorMessage = e.toString().contains('400')
                ? l10n.invalidDataRegistration
                : '${l10n.serverError}: ${e.toString()}';
          });
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerHighest.withValues(alpha: 1),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double horizontalPadding = constraints.maxWidth > 600 ? 40.0 : 20.0;
          
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 40.0),
                constraints: const BoxConstraints(maxWidth: 500),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(Icons.admin_panel_settings, size: 80, color: colorScheme.primary),
                      const SizedBox(height: 24),
                      Text(
                        l10n.setupSuperuser,
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.firstAccountSubtitle,
                        style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                        textAlign: TextAlign.center,
                      ),
                      if (_errorMessage != null) ...[
                        const SizedBox(height: 20),
                        _buildErrorBox(theme),
                      ],
                      const SizedBox(height: 32),
                      
                      _buildInput(emailController, l10n.emailLabel, Icons.email_outlined, TextInputType.emailAddress, l10n),
                      const SizedBox(height: 16),
                      
                      _buildInput(usernameController, l10n.nicknameLabel, Icons.person_outline, TextInputType.text, l10n),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: l10n.passwordLabel,
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                          ),
                        ),
                        validator: (v) => (v == null || v.length < 8) ? l10n.passwordTooShort : null,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: confirmPasswordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: l10n.confirmNewPasswordLabel,
                          prefixIcon: const Icon(Icons.lock_reset),
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) => (v != passwordController.text) ? l10n.passwordsDoNotMatch : null,
                      ),

                      const SizedBox(height: 40),

                      _isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : FilledButton(
                              onPressed: () => _registerUser(l10n),
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 18),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Text(
                                l10n.finishSetup.toUpperCase(),
                                style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label, IconData icon, TextInputType type, AppLocalizations l10n) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
      validator: (v) => (v == null || v.isEmpty) ? l10n.fieldRequired : null,
    );
  }

  Widget _buildErrorBox(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.error),
      ),
      child: Text(
        _errorMessage!,
        style: TextStyle(color: theme.colorScheme.error),
        textAlign: TextAlign.center,
      ),
    );
  }
}