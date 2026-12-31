import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/core/utils/platform_utils.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

class CreateShopQrDialog extends ConsumerStatefulWidget {
  const CreateShopQrDialog({super.key});

  static Future<void> show(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => const CreateShopQrDialog(),
    );
  }

  @override
  ConsumerState<CreateShopQrDialog> createState() => _CreateShopQrDialogState();
}

class _CreateShopQrDialogState extends ConsumerState<CreateShopQrDialog> {
  static const int _expirySecondsTotal = 300; // 5-minute total expiration timer
  int _secondsRemaining = _expirySecondsTotal;
  Timer? _countdownTimer;
  String? _tokenizedQrUrl;
  bool _isLoadingToken = true;

  @override
  void initState() {
    super.initState();
    _generateTokenizedUrl();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _generateTokenizedUrl() async {
    setState(() => _isLoadingToken = true);
    try {
      final token = await ref.read(storageServiceProvider).getToken();
      final user = ref.read(authControllerProvider).value;
      final userId = user?.userId ?? '';
      final ts = DateTime.now().millisecondsSinceEpoch;

      final webUrl = EnvironmentConfig.webUrl;
      final queryParams = <String>[];
      if (token != null && token.isNotEmpty) {
        queryParams.add('token=${Uri.encodeComponent(token)}');
      }
      if (userId.isNotEmpty) {
        queryParams.add('userId=${Uri.encodeComponent(userId)}');
      }
      queryParams.add('ts=$ts');

      final String queryString =
          queryParams.isNotEmpty ? '?${queryParams.join('&')}' : '';
      _tokenizedQrUrl = '$webUrl/#/account/create-shop$queryString';
    } catch (_) {
      final webUrl = EnvironmentConfig.webUrl;
      _tokenizedQrUrl = '$webUrl/#/account/create-shop';
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingToken = false;
          _secondsRemaining = _expirySecondsTotal;
        });
        _startTimer();
      }
    }
  }

  void _startTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  String _formatTimerText(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> _handleDownloadApk(BuildContext context) async {
    const String apkString = 'https://media.dhondooto.com/apk/app-release.apk';
    try {
      if (kIsWeb) {
        downloadFileDirectly(apkString, fileName: 'app-release.apk');
      } else {
        final Uri apkUrl = Uri.parse(apkString);
        await launchUrl(apkUrl, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('⚠️ APK Download Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isExpired = _secondsRemaining <= 0;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Row
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.phonelink_setup_rounded,
                      color: theme.colorScheme.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Create Shop on Mobile',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Scan tokenized QR code with mobile camera',
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // QR Code Card Container
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  border: Border.all(
                    color:
                        isExpired ? Colors.red.shade300 : Colors.grey.shade200,
                    width: isExpired ? 1.5 : 1.0,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_isLoadingToken)
                      const SizedBox(
                        height: 190,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Opacity(
                            opacity: isExpired ? 0.15 : 1.0,
                            child: QrImageView(
                              data: _tokenizedQrUrl ??
                                  '${EnvironmentConfig.webUrl}/#/account/create-shop',
                              version: QrVersions.auto,
                              size: 190.0,
                              backgroundColor: Colors.white,
                              embeddedImage: const AssetImage(
                                  'assets/images/app_logo.png'),
                              embeddedImageStyle: const QrEmbeddedImageStyle(
                                size: Size(36, 36),
                              ),
                              errorStateBuilder: (c, err) => const SizedBox(
                                height: 190,
                                child: Center(
                                    child: Icon(Icons.qr_code_2,
                                        size: 64, color: Colors.grey)),
                              ),
                            ),
                          ),
                          if (isExpired)
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.timer_off_rounded,
                                    color: Colors.red, size: 40),
                                const SizedBox(height: 6),
                                const Text(
                                  'QR Code Expired',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue.shade700,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 8),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                                  onPressed: _generateTokenizedUrl,
                                  icon: const Icon(Icons.refresh, size: 16),
                                  label: Text(context.l10n.refreshQrCode,
                                      style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                        ],
                      ),
                    const SizedBox(height: 10),

                    // Countdown & Status Badge
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isExpired
                              ? Icons.error_outline
                              : Icons.timer_outlined,
                          size: 14,
                          color: isExpired
                              ? Colors.red
                              : theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isExpired
                              ? 'Security Token Expired'
                              : 'Expires in ${_formatTimerText(_secondsRemaining)}',
                          style: TextStyle(
                            color: isExpired
                                ? Colors.red
                                : theme.colorScheme.primary,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Security & Handoff Note
              Text(
                'Scanning auto-authenticates your session on mobile. Token auto-refreshes every 5 minutes for security.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _handleDownloadApk(context),
                      icon: const Icon(Icons.android, size: 18),
                      label: const Text(
                        'Download App',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Got It',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
