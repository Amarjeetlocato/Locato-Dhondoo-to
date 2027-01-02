import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/localization/locale_provider.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/router/route_names.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});
  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();

  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  bool _otpSent = false;
  bool _loading = false;
  bool _googleLoading = false;
  bool _agreeToTerms = false;

  @override
  void initState() {
    super.initState();
    _termsRecognizer = TapGestureRecognizer()
      ..onTap = () => context.push(AppRoutes.terms);
    _privacyRecognizer = TapGestureRecognizer()
      ..onTap = () => context.push(AppRoutes.privacy);
    _restorePendingRegistrationState();
  }

  Future<void> _savePendingRegistrationState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('pending_otp_email', _emailCtrl.text.trim());
      await prefs.setString('pending_otp_name', _fullNameCtrl.text.trim());
      await prefs.setBool('pending_otp_sent', true);
    } catch (_) {}
  }

  Future<void> _restorePendingRegistrationState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isPending = prefs.getBool('pending_otp_sent') ?? false;
      final savedEmail = prefs.getString('pending_otp_email');
      final savedName = prefs.getString('pending_otp_name');

      if (isPending && savedEmail != null && savedEmail.isNotEmpty) {
        if (mounted) {
          setState(() {
            _emailCtrl.text = savedEmail;
            if (savedName != null) _fullNameCtrl.text = savedName;
            _otpSent = true;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Resumed pending OTP verification step'),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (_) {}
  }

  Future<void> _clearPendingRegistrationState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('pending_otp_email');
      await prefs.remove('pending_otp_name');
      await prefs.remove('pending_otp_sent');
    } catch (_) {}
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  void _handleGoogleSignIn() async {
    if (!_agreeToTerms) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.acceptTermsPrivacyError),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }
    setState(() => _googleLoading = true);
    try {
      final error =
          await ref.read(isLoggedInProvider.notifier).continueWithGoogle();
      if (!mounted) return;
      if (error == null) {
        context.go('/explore');
      } else {
        setState(() => _googleLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ErrorTranslator.translate(context, error))),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _googleLoading = false);
      }
    }
  }

  void _register() async {
    if (!_agreeToTerms) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.acceptTermsPrivacyError),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }
    if (_formKey.currentState!.validate()) {
      setState(() => _loading = true);
      final err = await ref.read(isLoggedInProvider.notifier).register(
          fullName: _fullNameCtrl.text,
          email: _emailCtrl.text,
          password: _passCtrl.text);
      if (mounted) {
        setState(() {
          _loading = false;
          if (err == null) {
            _otpSent = true;
            _savePendingRegistrationState();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(ErrorTranslator.translate(context, err))));
          }
        });
      }
    }
  }

  void _verify() async {
    if (_loading || _otpCtrl.text.length != 6) return;
    setState(() => _loading = true);
    final err = await ref
        .read(isLoggedInProvider.notifier)
        .verifyOtp(email: _emailCtrl.text, otp: _otpCtrl.text);
    if (mounted) {
      setState(() => _loading = false);
      if (err == null) {
        await _clearPendingRegistrationState();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content:
                  Text(AppLocalizations.of(context)!.accountVerifiedSuccess),
              backgroundColor: const Color(0xFF2E7D32),
            ),
          );
          context.go('/login');
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ErrorTranslator.translate(context, err))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(localeProvider);

    final languages = [
      {'name': l10n.english, 'native': 'English', 'code': 'en'},
      {'name': l10n.hindi, 'native': 'हिन्दी', 'code': 'hi'},
      {'name': l10n.bengali, 'native': 'বাংলা', 'code': 'bn'},
      {'name': l10n.marathi, 'native': 'मराठी', 'code': 'mr'},
      {'name': l10n.tamil, 'native': 'தமிழ்', 'code': 'ta'},
      {'name': l10n.telugu, 'native': 'తెలుగు', 'code': 'te'},
      {'name': l10n.kannada, 'native': 'ಕನ್ನಡ', 'code': 'kn'},
      {'name': l10n.malayalam, 'native': 'മലയാളം', 'code': 'ml'},
      {'name': l10n.gujarati, 'native': 'ગુજરાતી', 'code': 'gu'},
      {'name': l10n.punjabi, 'native': 'ਪੰਜਾਬੀ', 'code': 'pa'},
      {'name': l10n.odia, 'native': 'ଓଡ଼ିଆ', 'code': 'or'},
      {'name': l10n.assamese, 'native': 'অসমীয়া', 'code': 'as'},
      {'name': l10n.urdu, 'native': 'اردو', 'code': 'ur'},
    ];

    return Scaffold(
      body: Stack(children: [
        Container(
            decoration: const BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [
              0.0,
              0.4,
              0.7,
              1.0
            ],
                    colors: [
              Color(0xFF01579B),
              Color(0xFF4FC3F7),
              Color(0xFFFFB74D),
              Color(0xFFFFEB3B)
            ]))),
        Positioned(
            bottom: -50,
            left: 0,
            right: 0,
            child: Center(
                child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.4),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.yellow.withValues(alpha: 0.6),
                              blurRadius: 120,
                              spreadRadius: 60)
                        ])))),
        Center(
            child: SingleChildScrollView(
                child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                        width: 380,
                        margin: const EdgeInsets.all(24),
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.85),
                            border: Border.all(color: Colors.black, width: 2)),
                        child: Form(
                            key: _formKey,
                            child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                      _otpSent
                                          ? l10n.verification.toUpperCase()
                                          : l10n.registration.toUpperCase(),
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 4)),
                                  const SizedBox(height: 20),

                                  // Language Selector
                                  if (!_otpSent) ...[
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors.black, width: 1.5),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: languages.any((lang) =>
                                                  lang['code'] ==
                                                  currentLocale.languageCode)
                                              ? currentLocale.languageCode
                                              : 'en',
                                          isExpanded: true,
                                          items: languages
                                              .map((lang) => DropdownMenuItem(
                                                    value: lang['code'],
                                                    child: Text(
                                                        '${lang['native']} (${lang['name']})',
                                                        style: const TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 13)),
                                                  ))
                                              .toList(),
                                          onChanged: (code) {
                                            if (code != null) {
                                              ref
                                                  .read(localeProvider.notifier)
                                                  .setLocale(Locale(code));
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                  ],

                                  if (!_otpSent) ...[
                                    AuthTextField(
                                        controller: _fullNameCtrl,
                                        label: l10n.fullName.toUpperCase(),
                                        icon: Icons.person,
                                        validator: (v) =>
                                            (v == null || v.isEmpty)
                                                ? l10n.required.toUpperCase()
                                                : null),
                                    const SizedBox(height: 20),
                                    AuthTextField(
                                        controller: _emailCtrl,
                                        label: l10n.email.toUpperCase(),
                                        icon: Icons.email,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        validator: (v) =>
                                            (v == null || !v.contains('@'))
                                                ? l10n.invalid.toUpperCase()
                                                : null),
                                    const SizedBox(height: 20),
                                    AuthTextField(
                                        controller: _passCtrl,
                                        label: l10n.password.toUpperCase(),
                                        icon: Icons.lock,
                                        obscureText: true,
                                        validator: (v) =>
                                            (v == null || v.length < 8)
                                                ? l10n.min8Chars.toUpperCase()
                                                : null),
                                    const SizedBox(height: 18),
                                    // Terms of Service & Privacy Policy Checkbox
                                    InkWell(
                                      onTap: () {
                                        setState(() =>
                                            _agreeToTerms = !_agreeToTerms);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 24,
                                              width: 24,
                                              child: Checkbox(
                                                value: _agreeToTerms,
                                                activeColor: Colors.black,
                                                materialTapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                                onChanged: (val) {
                                                  setState(() => _agreeToTerms =
                                                      val ?? false);
                                                },
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: RichText(
                                                text: TextSpan(
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black87,
                                                    height: 1.4,
                                                  ),
                                                  children: [
                                                    TextSpan(
                                                        text: l10n.iAgreeToThe),
                                                    TextSpan(
                                                      text: l10n.termsOfService,
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        decoration:
                                                            TextDecoration
                                                                .underline,
                                                        color:
                                                            Color(0xFF0D47A1),
                                                      ),
                                                      recognizer:
                                                          _termsRecognizer,
                                                    ),
                                                    TextSpan(
                                                        text: l10n.andWord),
                                                    TextSpan(
                                                      text: l10n.privacyPolicy,
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        decoration:
                                                            TextDecoration
                                                                .underline,
                                                        color:
                                                            Color(0xFF0D47A1),
                                                      ),
                                                      recognizer:
                                                          _privacyRecognizer,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    AuthButton(
                                        text: l10n.createAccount.toUpperCase(),
                                        onPressed: (_loading || _googleLoading)
                                            ? null
                                            : _register,
                                        color: Colors.black,
                                        isLoading: _loading),
                                    const SizedBox(height: 18),
                                    Row(
                                      children: [
                                        const Expanded(
                                            child: Divider(
                                                color: Colors.black26,
                                                thickness: 1)),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12),
                                          child: Text(
                                            l10n.orDivider,
                                            style: TextStyle(
                                              color: Colors.black
                                                  .withValues(alpha: 0.6),
                                              fontSize: 10,
                                              fontWeight: FontWeight.w900,
                                              letterSpacing: 2,
                                            ),
                                          ),
                                        ),
                                        const Expanded(
                                            child: Divider(
                                                color: Colors.black26,
                                                thickness: 1)),
                                      ],
                                    ),
                                    const SizedBox(height: 18),
                                    GoogleSignInButton(
                                      isDark: false,
                                      isLoading: _googleLoading,
                                      onPressed: (_loading || _googleLoading)
                                          ? null
                                          : _handleGoogleSignIn,
                                    ),
                                  ] else ...[
                                    Text(l10n.otpSent.toUpperCase(),
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 24),
                                    AuthTextField(
                                        controller: _otpCtrl,
                                        label: l10n.otp.toUpperCase(),
                                        icon: Icons.security,
                                        keyboardType: TextInputType.number),
                                    const SizedBox(height: 40),
                                    AuthButton(
                                        text: l10n.verify.toUpperCase(),
                                        onPressed: _verify,
                                        color: const Color(0xFF1B5E20),
                                        isLoading: _loading),
                                    TextButton(
                                        onPressed: () =>
                                            setState(() => _otpSent = false),
                                        child: Text(
                                            l10n.editDetails.toUpperCase(),
                                            style:
                                                const TextStyle(fontSize: 10))),
                                  ],
                                  const SizedBox(height: 24),
                                  TextButton(
                                      onPressed: () => context.go('/login'),
                                      child: Text(
                                          l10n.alreadyHaveAccount.toUpperCase(),
                                          style: const TextStyle(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold))),

                                  const SizedBox(height: 12),
                                  // Direct Public Legal Links Footer
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      GestureDetector(
                                        onTap: () =>
                                            context.push(AppRoutes.terms),
                                        child: Text(
                                          l10n.termsOfService,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF0D47A1),
                                            fontWeight: FontWeight.w600,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                      const Padding(
                                        padding:
                                            EdgeInsets.symmetric(horizontal: 8),
                                        child: Text('•',
                                            style: TextStyle(
                                                color: Colors.black45,
                                                fontSize: 11)),
                                      ),
                                      GestureDetector(
                                        onTap: () =>
                                            context.push(AppRoutes.privacy),
                                        child: Text(
                                          l10n.privacyPolicy,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF0D47A1),
                                            fontWeight: FontWeight.w600,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ])))))),
      ]),
    );
  }
}
