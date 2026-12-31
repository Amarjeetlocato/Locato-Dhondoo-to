import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/l10n/app_localizations.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  int _step = 1; // 1: Email, 2: OTP, 3: New Password
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _prefillLoggedInEmail();
  }

  Future<void> _prefillLoggedInEmail() async {
    final userEmail = ref.read(authControllerProvider).value?.email;
    if (userEmail != null && userEmail.trim().isNotEmpty) {
      if (mounted && _emailController.text.isEmpty) {
        _emailController.text = userEmail.trim();
      }
      return;
    }
    final storedEmail = await ref.read(storageServiceProvider).getUserEmail();
    if (mounted &&
        storedEmail != null &&
        storedEmail.trim().isNotEmpty &&
        _emailController.text.isEmpty) {
      _emailController.text = storedEmail.trim();
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSendOtp() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final error = await ref.read(isLoggedInProvider.notifier).forgotPassword(
          email: _emailController.text.trim(),
        );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (error == null) {
      setState(() => _step = 2);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.otpSentEmail)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ErrorTranslator.translate(context, error))),
      );
    }
  }

  void _handleVerifyOtp() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    final otp = _otpController.text.trim();
    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.otpExact6Digits)),
      );
      return;
    }
    setState(() => _isLoading = true);

    final error =
        await ref.read(isLoggedInProvider.notifier).verifyForgotPasswordOtp(
              email: _emailController.text.trim(),
              otp: otp,
            );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (error == null) {
      setState(() => _step = 3);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ErrorTranslator.translate(context, error))),
      );
    }
  }

  void _handleResetPassword() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.passwordsDoNotMatch)),
      );
      return;
    }

    setState(() => _isLoading = true);

    final error = await ref.read(isLoggedInProvider.notifier).resetPassword(
          email: _emailController.text.trim(),
          newPassword: _passwordController.text,
        );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (error == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.successfullyUpdated)),
      );
      final isLoggedIn = ref.read(isLoggedInProvider);
      if (isLoggedIn) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(AppRoutes.settings);
        }
      } else {
        context.go(AppRoutes.login);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ErrorTranslator.translate(context, error))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isLoggedIn = ref.watch(isLoggedInProvider);
    final stepTitle = _step == 1
        ? (isLoggedIn
            ? l10n.changePassword.toUpperCase()
            : l10n.forgotPassword.toUpperCase())
        : (_step == 2 ? l10n.verify.toUpperCase() : l10n.save.toUpperCase());

    return Scaffold(
      body: Stack(
        children: [
          // Midnight/Moonlight Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0D47A1), // Royal Blue
                  Color(0xFF1A237E), // Midnight Blue
                  Color(0xFF000000), // Black
                ],
              ),
            ),
          ),
          // Moonlight Visual
          Positioned(
            top: 60,
            right: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.2),
                    blurRadius: 100,
                    spreadRadius: 20,
                  ),
                ],
              ),
            ),
          ),
          if (isLoggedIn || context.canPop())
            SafeArea(
              child: Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(
                          isLoggedIn ? AppRoutes.settings : AppRoutes.login,
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 380),
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.zero,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            stepTitle,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 4,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 32),
                          if (_step == 1) ...[
                            _buildTextField(
                              _emailController,
                              l10n.email.toUpperCase(),
                              Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                final v = (value ?? '').trim();
                                if (v.isEmpty)
                                  return l10n.required.toUpperCase();
                                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                    .hasMatch(v)) {
                                  return l10n.invalid.toUpperCase();
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 32),
                            _buildButton(
                              text: l10n.sendResetCode.toUpperCase(),
                              onPressed: _isLoading ? null : _handleSendOtp,
                              color: Colors.white.withValues(alpha: 0.2),
                            ),
                          ] else if (_step == 2) ...[
                            _buildTextField(
                              _otpController,
                              l10n.otpCode.toUpperCase(),
                              Icons.security,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                final v = (value ?? '').trim();
                                if (v.isEmpty)
                                  return l10n.required.toUpperCase();
                                if (v.length != 6) {
                                  return l10n.otpExact6Digits.toUpperCase();
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 28),
                            _buildButton(
                              text: l10n.verify.toUpperCase(),
                              onPressed: _isLoading ? null : _handleVerifyOtp,
                              color: Colors.white.withValues(alpha: 0.2),
                            ),
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: _isLoading ? null : _handleSendOtp,
                              child: Text(
                                l10n.sendResetCode.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ] else ...[
                            _buildTextField(
                              _passwordController,
                              l10n.password.toUpperCase(),
                              Icons.lock_outline,
                              obscureText: _obscurePassword,
                              onToggleVisibility: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.required.toUpperCase();
                                }
                                if (value.length < 8) {
                                  return l10n.min8Chars.toUpperCase();
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),
                            _buildTextField(
                              _confirmPasswordController,
                              l10n.confirmPassword.toUpperCase(),
                              Icons.lock_reset,
                              obscureText: _obscureConfirmPassword,
                              onToggleVisibility: () => setState(
                                () => _obscureConfirmPassword =
                                    !_obscureConfirmPassword,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.required.toUpperCase();
                                }
                                if (value != _passwordController.text) {
                                  return l10n.passwordsDoNotMatch.toUpperCase();
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 32),
                            _buildButton(
                              text: l10n.save.toUpperCase(),
                              onPressed:
                                  _isLoading ? null : _handleResetPassword,
                              color: const Color(0xFF2E7D32),
                            ),
                          ],
                          const SizedBox(height: 20),
                          TextButton(
                            onPressed: () {
                              if (isLoggedIn) {
                                if (context.canPop()) {
                                  context.pop();
                                } else {
                                  context.go(AppRoutes.settings);
                                }
                              } else {
                                context.go(AppRoutes.login);
                              }
                            },
                            child: Text(
                              isLoggedIn
                                  ? l10n.cancel.toUpperCase()
                                  : l10n.login.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      cursorColor: Colors.white,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.white70,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
        prefixIcon: Icon(icon, color: Colors.white, size: 20),
        suffixIcon: onToggleVisibility != null
            ? IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Colors.white70,
                  size: 20,
                ),
                onPressed: onToggleVisibility,
              )
            : null,
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.05),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Colors.white38, width: 1.5),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Colors.white, width: 2),
        ),
        errorStyle: const TextStyle(
          color: Colors.orangeAccent,
          fontWeight: FontWeight.bold,
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Colors.orangeAccent),
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildButton({
    required String text,
    required VoidCallback? onPressed,
    required Color color,
  }) {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(color: Colors.white24),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                ),
              ),
      ),
    );
  }
}
