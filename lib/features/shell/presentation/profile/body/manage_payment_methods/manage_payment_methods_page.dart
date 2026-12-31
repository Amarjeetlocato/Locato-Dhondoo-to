import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:locato/features/order_payment/presentation/controllers/order_payment_controller.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/features/order_payment/helpers/launch_upi_pay.dart';
import 'package:locato/features/shell/presentation/special/qr/upi_qr_generator_widget.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class ManagePaymentMethodsPage extends ConsumerStatefulWidget {
  final String businessId;
  final String initialUpiId;
  final String initialUpiId2;
  final String initialNotes;

  const ManagePaymentMethodsPage({
    super.key,
    required this.businessId,
    this.initialUpiId = '',
    this.initialUpiId2 = '',
    this.initialNotes = '',
  });

  @override
  ConsumerState<ManagePaymentMethodsPage> createState() =>
      _ManagePaymentMethodsPageState();
}

class _ManagePaymentMethodsPageState
    extends ConsumerState<ManagePaymentMethodsPage> {
  late TextEditingController _upiIdController;
  late TextEditingController _upiId2Controller;
  late TextEditingController _notesController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _upiIdController = TextEditingController(text: widget.initialUpiId);
    _upiId2Controller = TextEditingController(text: widget.initialUpiId2);
    _notesController = TextEditingController(text: widget.initialNotes);

    _upiIdController.addListener(_refreshState);
    _upiId2Controller.addListener(_refreshState);

    _fetchLivePaymentDetails();
  }

  void _refreshState() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _upiIdController.removeListener(_refreshState);
    _upiId2Controller.removeListener(_refreshState);
    _upiIdController.dispose();
    _upiId2Controller.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _fetchLivePaymentDetails() async {
    if (widget.businessId.isEmpty || widget.businessId == 'null') return;
    try {
      final details = await ref
          .read(orderPaymentRepositoryProvider)
          .fetchShopPaymentDetails(widget.businessId);
      if (details != null && mounted) {
        if (details.upiId != null &&
            details.upiId!.isNotEmpty &&
            _upiIdController.text.isEmpty) {
          _upiIdController.text = details.upiId!;
        }
        if (details.upiId2 != null &&
            details.upiId2!.isNotEmpty &&
            _upiId2Controller.text.isEmpty) {
          _upiId2Controller.text = details.upiId2!;
        }
        if (details.paymentNotes != null &&
            details.paymentNotes!.isNotEmpty &&
            _notesController.text.isEmpty) {
          _notesController.text = details.paymentNotes!;
        }
      }
    } catch (e) {
      debugPrint('ℹ️ [PAYMENT] Error fetching live payment details: $e');
    }
  }

  Future<void> _testLaunchUpiPay() async {
    final upi = _upiIdController.text.trim();
    if (upi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text(
                'Please enter a valid UPI ID first to test payment launch.')),
      );
      return;
    }

    final dashboard =
        ref.read(shopkeeperDashboardControllerProvider).value ?? {};
    final shopName =
        (dashboard['businessName'] ?? dashboard['shopName'] ?? 'Shop')
            .toString();

    await LaunchUpiPayHelper.launch(
      context: context,
      targetUpi: upi,
      shopName: shopName,
      orderId: 'TEST01',
      amount: 1.0,
    );
  }

  Future<void> _savePaymentSettings() async {
    final upiId = _upiIdController.text.trim();
    final upiId2 = _upiId2Controller.text.trim();
    final notes = _notesController.text.trim();

    setState(() => _isSaving = true);
    try {
      final dio = ref.read(dioProvider);

      final payload = {
        'upiId': upiId,
        'upiId2': upiId2,
        'paymentNotes': notes,
      };

      await dio.patch('/api/businesses/${widget.businessId}', data: payload);
      ShopRepositoryImpl.invalidateShopCache(widget.businessId);

      if (mounted) {
        final container = ProviderScope.containerOf(context, listen: false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.paymentDetailsUpdatedSuccess),
            backgroundColor: AppTheme.successColor,
          ),
        );
        Navigator.pop(context, true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(shopDetailControllerProvider(widget.businessId));
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.failedToSavePayment(e.toString())),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final dashboard =
        ref.watch(shopkeeperDashboardControllerProvider).value ?? {};
    final shopName =
        (dashboard['businessName'] ?? dashboard['shopName'] ?? 'Shop')
            .toString();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.managePaymentMethods,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.qr_code_2_rounded, color: Colors.blue, size: 28),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Enter your UPI IDs below. Our dynamic QR generator creates crisp vector QR codes on-the-fly with 3D Flip & Test Payment Launch support.',
                      style: TextStyle(
                          fontSize: 12, color: Colors.black87, height: 1.3),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // UPI Inputs Card
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Primary UPI ID (GPay / PhonePe / Paytm)',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 6),
                    AutoSemantics(
                      label: 'primary_upi_id_input',
                      isTextField: true,
                      child: TextField(
                        controller: _upiIdController,
                        decoration: InputDecoration(
                          hintText: 'e.g. merchant@okaxis',
                          prefixIcon: const Icon(
                              Icons.account_balance_wallet_outlined,
                              color: Colors.blue),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Secondary UPI ID (Backup)',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 6),
                    AutoSemantics(
                      label: 'secondary_upi_id_input',
                      isTextField: true,
                      child: TextField(
                        controller: _upiId2Controller,
                        decoration: InputDecoration(
                          hintText: 'e.g. merchant@ybl',
                          prefixIcon: const Icon(
                              Icons.account_balance_wallet_outlined,
                              color: Colors.purple),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Dynamic Generated QR Preview Section
            const Text('Dynamic Generated QR Preview',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text(
                'Generated on-the-fly with 3D Flip Card support. Test launch anytime below.',
                style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 16),

            Center(
              child: UpiQrGeneratorWidget(
                upiId: _upiIdController.text,
                upiId2: _upiId2Controller.text,
                shopName: shopName,
                onTestLaunchUpi: _testLaunchUpiPay,
              ),
            ),
            const SizedBox(height: 28),

            // Notes Section
            Text(
              l10n.paymentNotesInstructions,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Optional instructions displayed to customers on the payment modal.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            AutoSemantics(
              label: 'payment_instructions_notes',
              isTextField: true,
              child: TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText:
                      'e.g. Please share the payment screenshot in chat after completing the payment.',
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 40),
                    child: Icon(Icons.note_alt_outlined, color: Colors.blue),
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
              ),
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: AutoSemantics(
                label: 'save_payment_details_button',
                isButton: true,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _savePaymentSettings,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.check_circle_outline),
                  label: Text(
                    _isSaving ? 'Saving Changes...' : l10n.savePaymentDetails,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}
