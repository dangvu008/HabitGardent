/// File: login_screen.dart | Purpose: Email/offline auth + future Supabase hook | Layer: Presentation | Domain: Auth | Deps: PrefsService, AppConstants, go_router
library;

import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_garden/core/assets/garden_assets.dart';
import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/services/prefs_service.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/presentation/widgets/garden_asset.dart';
import 'package:uuid/uuid.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLogin = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ─── Offline Auth Helpers ─────────────────────────────────────────────────

  /// SHA-256 hash of "email:password" — never store plain-text credentials.
  String _hashCredentials(String email, String password) {
    final raw = utf8.encode('${email.trim().toLowerCase()}:$password');
    return sha256.convert(raw).toString();
  }

  /// [Domain:Auth] STEP 1: Validate → hash → compare or register locally.
  Future<void> _handleAuth() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final email = _emailController.text.trim().toLowerCase();
    final hash = _hashCredentials(email, _passwordController.text);
    final storedHash = PrefsService.getString('auth_hash_$email');

    // [Domain:Auth] STEP 2: Register (first time) or Login
    if (_isLogin) {
      if (storedHash == null) {
        _setError('No account found. Switch to Sign up.');
        return;
      }
      if (storedHash != hash) {
        _setError('Incorrect password.');
        return;
      }
    } else {
      if (storedHash != null) {
        _setError('Email already registered. Switch to Login.');
        return;
      }
      // [Domain:Auth] STEP 3: Persist credential hash + create local user ID
      final userId = const Uuid().v4();
      await PrefsService.setString('auth_hash_$email', hash);
      await PrefsService.setString(AppConstants.keyUserId, userId);
      await PrefsService.setString('auth_email', email);
    }

    // [Domain:Auth] STEP 4: Mark session active
    await PrefsService.setBool(AppConstants.keyOnboardingComplete, true);

    if (!mounted) return;
    setState(() => _isLoading = false);
    context.go('/home');
  }

  void _setError(String message) {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _errorMessage = message;
    });
  }

  void _handleGoogleSignIn() {
    // Google sign-in requires Supabase OAuth — available in next release.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text('Google sign-in coming soon — use email or skip for now.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 48),

                // Logo and title
                const Center(
                  child: GardenAsset(
                    asset: GardenAssets.appMark,
                    size: 88,
                    semanticLabel: 'Habit Garden',
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Habit Garden',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: AppColors.primary,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Grow your habits, grow yourself',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textMedium,
                      ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 48),

                // Email field
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Email is required';
                    }
                    final emailRx = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                    if (!emailRx.hasMatch(v.trim())) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password field
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline_rounded),
                  ),
                  obscureText: true,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Password is required';
                    if (v.length < 6) return 'At least 6 characters';
                    return null;
                  },
                ),
                const SizedBox(height: 8),

                // Inline error
                if (_errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _errorMessage!,
                      style:
                          const TextStyle(color: AppColors.error, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  ),

                const SizedBox(height: 16),

                // Login/Register button
                ElevatedButton(
                  onPressed: _isLoading ? null : _handleAuth,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(_isLogin ? 'Login' : 'Create Account'),
                ),
                const SizedBox(height: 12),

                // Toggle login/register
                TextButton(
                  onPressed: () => setState(() {
                    _isLogin = !_isLogin;
                    _errorMessage = null;
                  }),
                  child: Text(
                    _isLogin
                        ? "Don't have an account? Sign up"
                        : 'Already have an account? Login',
                  ),
                ),

                const SizedBox(height: 16),

                // Divider
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'or',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textMedium,
                            ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 16),

                // Google sign in (disabled until Supabase OAuth is ready)
                OutlinedButton.icon(
                  onPressed: _handleGoogleSignIn,
                  icon: const Text('G',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  label: const Text('Continue with Google'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Skip for now
                TextButton(
                  onPressed: () => context.go('/home'),
                  child: const Text(
                    'Skip for now (use offline)',
                    style: TextStyle(color: AppColors.textLight),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
