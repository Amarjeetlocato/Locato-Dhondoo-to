import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';

class ShopPaymentQrModal extends ConsumerStatefulWidget {
  final String shopId;
  final String shopName;
  final String orderId;
  final double amount;
  final String? initialUpiId;
  final String? initialUpiId2;
  final List<String>? initialQrCodes;
  final String? initialNotes;
  final String? logoUrl;

  const ShopPaymentQrModal({
    super.key,
    required this.shopId,
    required this.shopName,
    required this.orderId,
    required this.amount,
    this.initialUpiId,
    this.initialUpiId2,
    this.initialQrCodes,
    this.initialNotes,
    this.logoUrl,
  });

  /// Opens the dedicated full-screen Payment & QR page
  static void show(
    BuildContext context, {
    required String shopId,
    required String shopName,
    required String orderId,
    required double amount,
    String? initialUpiId,
    String? initialUpiId2,
    List<String>? initialQrCodes,
    String? initialNotes,
    String? logoUrl,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => ShopPaymentQrModal(
          shopId: shopId,
          shopName: shopName,
          orderId: orderId,
          amount: amount,
          initialUpiId: initialUpiId,
          initialUpiId2: initialUpiId2,
          initialQrCodes: initialQrCodes,
          initialNotes: initialNotes,
          logoUrl: logoUrl,
        ),
      ),
    );
  }

  @override
  ConsumerState<ShopPaymentQrModal> createState() => _ShopPaymentQrModalState();
}

class _ShopPaymentQrModalState extends ConsumerState<ShopPaymentQrModal>
    with SingleTickerProviderStateMixin {
  final ScreenshotController _screenshotController = ScreenshotController();
  bool _isLoading = true;
  String? _upiId;
  String? _upiId2;
  String? _qr1Url;
  String? _qr2Url;
  List<String> _qrCodes = [];
  String? _paymentNotes;
  String? _resolvedLogo;
  String? _copiedUpi;

  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(_flipController);

    _upiId = widget.initialUpiId;
    _upiId2 = widget.initialUpiId2;
    _qrCodes = widget.initialQrCodes ?? [];
    if (_qrCodes.isNotEmpty) _qr1Url = _qrCodes[0];
    if (_qrCodes.length > 1) _qr2Url = _qrCodes[1];
    _paymentNotes = widget.initialNotes;
    _resolvedLogo = widget.logoUrl;

    // Check fast cache first
    final cached = ShopRepositoryImpl.getCachedShop(widget.shopId);
    if (cached != null) {
      _resolvedLogo ??= cached['logoUrl']?.toString();
      _upiId ??= (cached['upiId'] ?? cached['upi_id'] ?? cached['paymentUpiId'])?.toString();
      _upiId2 ??= (cached['upiId2'] ?? cached['upi_id_2'])?.toString();
      _paymentNotes ??= (cached['paymentNotes'] ?? cached['payment_notes'] ?? cached['upiNotes'])?.toString();

      final cQr1 = (cached['paymentQrCode1Url'] ?? cached['payment_qr_code1_url'])?.toString();
      final cQr2 = (cached['paymentQrCode2Url'] ?? cached['payment_qr_code2_url'])?.toString();
      if (cQr1 != null && cQr1.trim().isNotEmpty && cQr1 != 'null') _qr1Url ??= cQr1.trim();
      if (cQr2 != null && cQr2.trim().isNotEmpty && cQr2 != 'null') _qr2Url ??= cQr2.trim();

      final rawQr = cached['paymentQrCodes'] ?? cached['payment_qr_codes'];
      if (rawQr is List && rawQr.isNotEmpty) {
        _qrCodes = rawQr.map((e) => e.toString()).where((e) => e.trim().isNotEmpty && e != 'null').toList();
        if (_qrCodes.isNotEmpty) _qr1Url ??= _qrCodes[0];
        if (_qrCodes.length > 1) _qr2Url ??= _qrCodes[1];
      }
    }

    // Always fetch authoritative live payment details in background to ensure fresh QR
    if (_qr1Url == null && _qrCodes.isEmpty) {
      _fetchShopPaymentDetails();
    } else {
      _isLoading = false;
      _fetchShopPaymentDetails();
    }
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _toggleFlip() {
    if (_flipController.isCompleted) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
  }

  Future<void> _fetchShopPaymentDetails() async {
    try {
      final dio = ref.read(dioProvider);
      dynamic res;
      try {
        res = await dio.get('/api/businesses/${widget.shopId}/payment-methods');
      } catch (_) {
        res = await dio.get('/api/businesses/${widget.shopId}');
      }

      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;

      if (data is Map && mounted) {
        setState(() {
          _upiId = (data['upiId'] ?? data['upi_id'] ?? data['paymentUpiId'])?.toString();
          _upiId2 = (data['upiId2'] ?? data['upi_id_2'])?.toString();
          _resolvedLogo ??= data['logoUrl']?.toString();

          _qr1Url = (data['paymentQrCode1Url'] ?? data['payment_qr_code1_url'])?.toString();
          _qr2Url = (data['paymentQrCode2Url'] ?? data['payment_qr_code2_url'])?.toString();

          final rawQr = data['paymentQrCodes'] ?? data['payment_qr_codes'];
          List<String> list = [];
          if (rawQr is List) {
            list = rawQr.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
          } else if (rawQr is String && rawQr.trim().isNotEmpty) {
            list = rawQr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
          }

          if (_qr1Url != null && _qr1Url!.trim().isNotEmpty && !list.contains(_qr1Url!.trim())) {
            list.insert(0, _qr1Url!.trim());
          }
          if (_qr2Url != null && _qr2Url!.trim().isNotEmpty && !list.contains(_qr2Url!.trim())) {
            list.add(_qr2Url!.trim());
          }

          _qrCodes = list;
          _paymentNotes = (data['paymentNotes'] ?? data['payment_notes'] ?? data['upiNotes'])?.toString();
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _launchUpiPay(String targetUpi) async {
    final upi = targetUpi.trim();
    if (upi.isEmpty) return;

    final amountStr = widget.amount.toStringAsFixed(2);
    final cleanShopName = widget.shopName.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '');
    final shortOrderId = widget.orderId.length > 6 ? widget.orderId.substring(widget.orderId.length - 6) : widget.orderId;

    final upiUriString = 'upi://pay?pa=$upi&pn=${Uri.encodeComponent(cleanShopName)}&am=$amountStr&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}';
    final Uri upiUri = Uri.parse(upiUriString);

    try {
      final launched = await launchUrl(upiUri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        await launchUrl(upiUri);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.couldNotOpenPaymentAppError(e.toString())),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    HapticFeedback.lightImpact();
    setState(() => _copiedUpi = text);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted && _copiedUpi == text) {
        setState(() => _copiedUpi = null);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text(context.l10n.labelCopiedUpiHint(label))),
          ],
        ),
        backgroundColor: const Color(0xFF15803D),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _shareQr() async {
    try {
      final Uint8List? image = await _screenshotController.capture();
      if (image == null) return;

      final shareText = 'Payment QR Code for Order #${widget.orderId} at ${widget.shopName}: ₹${widget.amount.toStringAsFixed(2)}';

      if (kIsWeb) {
        await Share.shareXFiles(
          [XFile.fromData(image, name: 'payment_QR_${widget.orderId}.png', mimeType: 'image/png')],
          text: shareText,
        );
      } else {
        final directory = await getTemporaryDirectory();
        final file = File('${directory.path}/payment_QR_${widget.orderId}.png');
        await file.writeAsBytes(image);

        await Share.shareXFiles(
          [XFile(file.path)],
          text: shareText,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorSharingQr(e.toString()))),
        );
      }
    }
  }

  Future<void> _downloadQr() async {
    try {
      final Uint8List? image = await _screenshotController.capture();
      if (image == null) return;

      if (kIsWeb) {
        await Share.shareXFiles(
          [XFile.fromData(image, name: 'payment_QR_${widget.orderId}.png', mimeType: 'image/png')],
          text: 'Payment QR Code - ${widget.shopName}',
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.paymentQrDownloadedSuccess)),
          );
        }
        return;
      }

      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      final dirPath = directory?.path ?? (await getApplicationDocumentsDirectory()).path;
      final fileName = 'payment_QR_${widget.orderId}.png';
      final file = File('$dirPath/$fileName');
      await file.writeAsBytes(image);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.paymentQrSavedPath(file.path))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorSavingQr(e.toString()))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final amountFormatted = widget.amount.toStringAsFixed(2);
    final shortOrderId = widget.orderId.length > 6 ? widget.orderId.substring(widget.orderId.length - 6).toUpperCase() : widget.orderId.toUpperCase();

    final primaryQr = (_qr1Url != null && _qr1Url!.trim().isNotEmpty)
        ? _qr1Url!
        : (_qrCodes.isNotEmpty ? _qrCodes[0] : '');

    final secondaryQr = (_qr2Url != null && _qr2Url!.trim().isNotEmpty)
        ? _qr2Url!
        : (_qrCodes.length > 1 ? _qrCodes[1] : primaryQr);

    final isSingleQr = primaryQr == secondaryQr || secondaryQr.isEmpty;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Order Payment',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Order #$shortOrderId • ${widget.shopName}',
              style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
            ),
          ],
        ),
        elevation: 0,
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'Share QR',
            onPressed: _shareQr,
          ),
          IconButton(
            icon: const Icon(Icons.download_outlined),
            tooltip: 'Download QR',
            onPressed: _downloadQr,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  children: [
                    // ============================================================
                    // 1. LARGE PROMINENT SCANNER QR CARD (Styled like ProfileQrPage)
                    // ============================================================
                    Screenshot(
                      controller: _screenshotController,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.grey.shade200),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.06),
                              blurRadius: 16,
                              spreadRadius: 2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Shop Logo & Name with Verified Badge
                            VerifiedBadgeAvatar(
                              logoUrl: _resolvedLogo,
                              radius: 32,
                              shopId: widget.shopId,
                              shopName: widget.shopName,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              widget.shopName,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),

                            // Gentle Total Amount Highlight Banner
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0FDF4), // gentle mint background
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: const Color(0xFFBBF7D0)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'TOTAL PAYABLE',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.8,
                                          color: Color(0xFF166534),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Order #$shortOrderId',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade600,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text(
                                        '₹',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF15803D),
                                        ),
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        amountFormatted,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xFF15803D),
                                          letterSpacing: -0.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 18),

                            // ========================================================
                            // LARGE SCANNER DISPLAY (Physical QR or Dynamic UPI QR)
                            // ========================================================
                            if (primaryQr.isNotEmpty)
                              _build3DFlipScannerCard(
                                frontUrl: primaryQr,
                                backUrl: secondaryQr,
                                isSingleQr: isSingleQr,
                                isDark: false,
                                amountFormatted: amountFormatted,
                              )
                            else if (_upiId != null && _upiId!.isNotEmpty)
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  QrImageView(
                                    data: 'upi://pay?pa=$_upiId&pn=${Uri.encodeComponent(widget.shopName)}&am=$amountFormatted&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}',
                                    version: QrVersions.auto,
                                    size: 240.0,
                                    gapless: false,
                                    errorCorrectionLevel: QrErrorCorrectLevel.H,
                                    embeddedImage: const AssetImage('assets/images/app_logo.png'),
                                    embeddedImageStyle: const QrEmbeddedImageStyle(
                                      size: Size(44, 44),
                                    ),
                                  ),
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white, width: 3),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.12),
                                          blurRadius: 6,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                    ),
                                    child: ClipOval(
                                      child: Image.asset(
                                        'assets/images/app_logo.png',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            else
                              Container(
                                padding: const EdgeInsets.all(32),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Column(
                                  children: [
                                    Icon(Icons.qr_code_scanner_rounded, size: 64, color: Colors.grey),
                                    SizedBox(height: 12),
                                    Text(
                                      'No QR code uploaded by shop yet.\nPlease pay directly using UPI ID or in person.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 13, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),

                            const SizedBox(height: 16),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.verified_user_outlined, size: 16, color: Colors.green),
                                SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'Scan & Pay with any UPI app (GPay, PhonePe, Paytm, BHIM)',
                                    style: TextStyle(color: Colors.black54, fontSize: 11, fontWeight: FontWeight.w600),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ============================================================
                    // 2. BOTTOM MAIN ACTION: OPEN INSTALLED UPI PLATFORM / APP
                    // ============================================================
                    if (_upiId != null && _upiId!.isNotEmpty) ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _launchUpiPay(_upiId!),
                          icon: const Icon(Icons.flash_on_rounded, size: 20),
                          label: const Text(
                            'Pay via UPI App (GPay / PhonePe / Paytm)',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.2),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF15803D), // gentle emerald green
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 1,
                          ),
                        ),
                      ),
                      if (_upiId2 != null && _upiId2!.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => _launchUpiPay(_upiId2!),
                            icon: const Icon(Icons.account_balance_wallet_rounded, size: 18, color: Colors.indigo),
                            label: Text(
                              'Pay via Secondary UPI (${_upiId2!})',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.indigo),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: BorderSide(color: Colors.indigo.shade300, width: 1.5),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                          ),
                        ),
                      ],
                    ] else if (_upiId2 != null && _upiId2!.isNotEmpty) ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _launchUpiPay(_upiId2!),
                          icon: const Icon(Icons.flash_on_rounded, size: 20),
                          label: const Text(
                            'Pay via Secondary UPI',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF15803D),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 1,
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 16),

                    // ============================================================
                    // 3. COPY UPI ID DETAILS (Gentle & refined card design)
                    // ============================================================
                    if (_upiId != null && _upiId!.isNotEmpty)
                      _buildUpiCard(context, label: 'Primary UPI ID', value: _upiId!, isDark: isDark),

                    if (_upiId2 != null && _upiId2!.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      _buildUpiCard(context, label: 'Secondary UPI ID', value: _upiId2!, isDark: isDark),
                    ],

                    // 4. Payment Notes / Instructions
                    if (_paymentNotes != null && _paymentNotes!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF), // soft blue background
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFBFDBFE)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.notes_rounded, color: Color(0xFF2563EB), size: 18),
                                SizedBox(width: 6),
                                Text('Shop Payment Note', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF2563EB))),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(_paymentNotes!, style: const TextStyle(fontSize: 12, color: Colors.black87, height: 1.3)),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildUpiCard(BuildContext context, {required String label, required String value, required bool isDark}) {
    final bool isCopied = _copiedUpi == value;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCopied
              ? const Color(0xFF22C55E)
              : (isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
          width: isCopied ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? Colors.blue.shade900.withValues(alpha: 0.3) : Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.account_balance_wallet_outlined, size: 20, color: Color(0xFF2563EB)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                SelectableText(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _copyToClipboard(value, label),
              borderRadius: BorderRadius.circular(10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isCopied
                      ? const Color(0xFFDCFCE7)
                      : (isDark ? Colors.grey.shade800 : Colors.white),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isCopied
                        ? const Color(0xFF86EFAC)
                        : (isDark ? Colors.grey.shade700 : const Color(0xFFCBD5E1)),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isCopied ? Icons.check_rounded : Icons.copy_rounded,
                      size: 14,
                      color: isCopied ? const Color(0xFF15803D) : const Color(0xFF2563EB),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isCopied ? 'Copied' : 'Copy',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isCopied ? const Color(0xFF15803D) : const Color(0xFF2563EB),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _build3DFlipScannerCard({
    required String frontUrl,
    required String backUrl,
    required bool isSingleQr,
    required bool isDark,
    required String amountFormatted,
  }) {
    return GestureDetector(
      onTap: _toggleFlip,
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (context, child) {
          final angle = _flipAnimation.value * math.pi;
          final transform = Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle);

          final showFront = _flipAnimation.value < 0.5;

          return Transform(
            transform: transform,
            alignment: Alignment.center,
            child: showFront
                ? _buildQrSideCard(
                    url: frontUrl,
                    sideLabel: isSingleQr ? 'MAIN SCANNER QR' : 'SCANNER QR 1 (Tap to Flip 🔄)',
                    badgeColor: Colors.blue,
                    isDark: isDark,
                  )
                : Transform(
                    transform: Matrix4.identity()..rotateY(math.pi),
                    alignment: Alignment.center,
                    child: _buildQrSideCard(
                      url: backUrl.isNotEmpty ? backUrl : frontUrl,
                      sideLabel: isSingleQr ? 'MAIN SCANNER QR' : 'SCANNER QR 2 (Tap to Flip 🔄)',
                      badgeColor: Colors.purple,
                      isDark: isDark,
                    ),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildQrSideCard({
    required String url,
    required String sideLabel,
    required Color badgeColor,
    required bool isDark,
  }) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: badgeColor.withValues(alpha: 0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: badgeColor.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.flip_rounded, size: 14, color: badgeColor),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    sideLabel,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(6),
                child: CommonNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
