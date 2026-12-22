import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isGoogleLoading = false;
  bool _obscurePassword = true;

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      try {
        final error = await ref.read(isLoggedInProvider.notifier).login(
          email: _identifierController.text,
          password: _passwordController.text,
        );
        
        if (!mounted) return;
        
        if (error == null) {
          context.go('/explore');
        } else {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(ErrorTranslator.translate(context, error))),
          );
        }
      } catch (e) {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  void _handleGoogleSignIn() async {
    setState(() => _isGoogleLoading = true);
    try {
      final error = await ref.read(isLoggedInProvider.notifier).continueWithGoogle();
      if (!mounted) return;
      if (error == null) {
        context.go('/explore');
      } else {
        setState(() => _isGoogleLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ErrorTranslator.translate(context, error))),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isGoogleLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Stack(
        children: [
          // Sunset Scenario Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.3, 0.6, 1.0],
                colors: [
                  Color(0xFF311B92), // Deep Purple
                  Color(0xFF4527A0), // Indigo
                  Color(0xFFD84315), // Deep Orange / Sunset Red
                  Color(0xFFEF6C00), // Orange
                ],
              ),
            ),
          ),
          // Setting Sun Visual
          Positioned(
            bottom: 60,
            left: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    blurRadius: 150,
                    spreadRadius: 60,
                  ),
                ],
              ),
            ),
          ),
          // Modern High-Contrast Login Form
          Center(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
              child: SingleChildScrollView(
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      width: 380,
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.all(32.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.zero,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 40,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              context.l10n.login.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 6,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 40),
                            
                            _buildTextField(
                              _identifierController, 
                              l10n.email.toUpperCase(), 
                              Icons.email_outlined,
                              validator: (value) => value == null || value.isEmpty ? l10n.required.toUpperCase() : null,
                            ),
                            const SizedBox(height: 20),
                            _buildTextField(
                              _passwordController, 
                              l10n.password.toUpperCase(), 
                              Icons.lock_outline, 
                              obscureText: _obscurePassword,
                              onToggleVisibility: () => setState(() => _obscurePassword = !_obscurePassword),
                              validator: (value) {
                                if (value == null || value.isEmpty) return l10n.required.toUpperCase();
                                if (value.length < 8) return l10n.min8Chars.toUpperCase();
                                return null;
                              },
                            ),
                            
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => context.go('/forgot-password'),
                                child: Text(
                                  '${l10n.forgotPassword.toUpperCase()}?',
                                  style: const TextStyle(color: Colors.white60, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 40),
                            _buildButton(
                              text: l10n.login.toUpperCase(),
                              onPressed: (_isLoading || _isGoogleLoading) ? null : _handleLogin,
                              color: Colors.white,
                              isLoading: _isLoading,
                            ),
                            
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                const Expanded(child: Divider(color: Colors.white24, thickness: 1)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: Text(
                                    l10n.orDivider,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.6),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ),
                                const Expanded(child: Divider(color: Colors.white24, thickness: 1)),
                              ],
                            ),
                            const SizedBox(height: 18),

                            GoogleSignInButton(
                              isDark: true,
                              isLoading: _isGoogleLoading,
                              onPressed: (_isLoading || _isGoogleLoading) ? null : _handleGoogleSignIn,
                            ),
                            
                            const SizedBox(height: 24),
                            Container(height: 0.5, color: Colors.white24),
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: () => context.go('/register'),
                              child: Text(
                                '${l10n.newUser} ${l10n.createAccount.toUpperCase()}',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white70, 
                                  fontSize: 10, 
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () => context.push(AppRoutes.terms),
                                  child: Text(
                                    l10n.termsOfService,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Text('•', style: TextStyle(color: Colors.white38, fontSize: 11)),
                                ),
                                GestureDetector(
                                  onTap: () => context.push(AppRoutes.privacy),
                                  child: Text(
                                    l10n.privacyPolicy,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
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
    String? Function(String?)? validator,
  }) {
    return AutoSemantics(
      label: label,
      isTextField: true,
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        cursorColor: Colors.white,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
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
            borderSide: BorderSide(color: Colors.white, width: 1.5),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Colors.white, width: 2.5),
          ),
          errorStyle: const TextStyle(color: Color(0xFFFFAB40), fontWeight: FontWeight.bold, fontSize: 11),
          errorBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFFFFAB40), width: 1.5),
          ),
          focusedErrorBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFFFFAB40), width: 2.5),
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildButton({required String text, required VoidCallback? onPressed, required Color color, required bool isLoading}) {
    return AutoSemantics(
      label: text,
      isButton: true,
      child: SizedBox(
        height: 55,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: color == Colors.white ? Colors.black : Colors.white,
            elevation: 0,
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          ),
          child: isLoading
            ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: color == Colors.white ? Colors.black : Colors.white, strokeWidth: 2))
            : Text(
                text, 
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 3),
              ),
        ),
      ),
    );
  }
}
