import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/cart/presentation/widgets/cart_widgets.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/l10n/app_localizations.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  final _addressController = TextEditingController();
  final _noteController = TextEditingController();
  bool _isPlacingOrder = false;
  double? _selectedLat;
  double? _selectedLng;
  String _fulfillmentType = 'HOME_DELIVERY'; // 'HOME_DELIVERY' or 'SELF_PICKUP'

  @override
  void dispose() {
    _addressController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    final l10n = AppLocalizations.of(context)!;

    if (!isLoggedIn) {
      return const CartAuthWallWidget();
    }

    final cartAsync = ref.watch(cartControllerProvider);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && context.mounted) {
          context.go('/explore');
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.keyboard_arrow_down, size: 28),
            tooltip: l10n.backToExplore,
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                context.go('/explore');
              }
            },
          ),
          title: Text(l10n.shoppingCart,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _confirmClearCart(),
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            await ref.read(cartControllerProvider.notifier).fetchCart();
          },
          child: cartAsync.when(
            data: (items) {
              if (items.isEmpty) {
                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics()),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: const EmptyCartWidget(),
                  ),
                );
              }

              // Group items by shopId
              final Map<String, List<CartItem>> groupedItems = {};
              for (var item in items) {
                final rawShopId = item.shopId.trim();
                final validShopId =
                    (rawShopId.isNotEmpty && rawShopId != 'null')
                        ? rawShopId
                        : 'GENERAL_SHOP';
                groupedItems.putIfAbsent(validShopId, () => []).add(item);
              }

              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                padding: const EdgeInsets.all(16),
                itemCount: groupedItems.keys.length + 1,
                itemBuilder: (context, index) {
                  if (index == groupedItems.keys.length) {
                    return const AppFooter();
                  }
                  final shopId = groupedItems.keys.elementAt(index);
                  final shopItems = groupedItems[shopId]!;
                  return CartShopSectionCard(
                    shopId: shopId,
                    items: shopItems,
                    onCheckout: () =>
                        _openCheckoutBottomSheet(shopId, shopItems),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics()),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Center(
                    child: Text(ErrorTranslator.translate(
                        context, e.toString()))),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openCheckoutBottomSheet(String shopId, List<CartItem> shopItems) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => CartCheckoutBottomSheet(
        shopId: shopId,
        shopItems: shopItems,
        addressController: _addressController,
        noteController: _noteController,
        fulfillmentType: _fulfillmentType,
        onFulfillmentTypeChanged: (type) {
          setState(() => _fulfillmentType = type);
        },
        onPlaceOrder: _handlePlaceOrder,
        isPlacingOrder: _isPlacingOrder,
      ),
    );
  }

  void _confirmClearCart() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.clearCart),
        content: Text(l10n.confirmClearCart),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel.toUpperCase())),
          TextButton(
            onPressed: () {
              ref.read(cartControllerProvider.notifier).clearCart();
              context.pop();
            },
            child: Text(l10n.delete.toUpperCase(),
                style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _handlePlaceOrder() async {
    final l10n = AppLocalizations.of(context)!;
    final isHomeDelivery = _fulfillmentType == 'HOME_DELIVERY';

    if (isHomeDelivery && _addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.enterAddress)));
      return;
    }

    final deliveryAddress =
        isHomeDelivery ? _addressController.text.trim() : 'SELF_PICKUP_STORE';

    setState(() => _isPlacingOrder = true);
    try {
      if (isHomeDelivery && (_selectedLat == null || _selectedLng == null)) {
        final meta = ref.read(activeLocationMetaProvider);
        if (meta != null &&
            LocationService.isValidCoordinate(meta.latitude, meta.longitude)) {
          _selectedLat = meta.latitude;
          _selectedLng = meta.longitude;
        } else {
          try {
            final pos = await ref
                .read(locationServiceProvider.notifier)
                .getCurrentLocation(
                  fallbackToDefault: false,
                  forceGps: false,
                  maxWait: const Duration(seconds: 2),
                );
            if (pos != null &&
                LocationService.isValidCoordinate(
                    pos.latitude, pos.longitude) &&
                !LocationService.isDefaultLocation(
                    pos.latitude, pos.longitude)) {
              _selectedLat = pos.latitude;
              _selectedLng = pos.longitude;
            }
          } catch (_) {}
        }
      }

      await ref.read(orderActionProvider).placeOrder(
            deliveryAddress: deliveryAddress,
            customerNote: _noteController.text.trim(),
            latitude: isHomeDelivery ? _selectedLat : null,
            longitude: isHomeDelivery ? _selectedLng : null,
            fulfillmentType: _fulfillmentType,
            deliveryFee: 0.0,
          );

      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.orderPlacedSuccess)));
        ref
            .read(cartControllerProvider.notifier)
            .fetchCart(isBackground: true);
        context.pushReplacement('/orders');
      }
    } catch (e) {
      if (mounted) {
        final errText = getDioError(e);
        final lower = errText.toLowerCase();
        final isLimitError = lower.contains('limit') ||
            lower.contains('subscrib') ||
            lower.contains('plan') ||
            errText.toUpperCase().contains('LIMIT');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '${l10n.orderFailed}: ${ErrorTranslator.translate(context, errText)}'),
            backgroundColor: isLimitError ? Colors.amber.shade900 : null,
            action: isLimitError
                ? SnackBarAction(
                    label: l10n.upgradePlan,
                    textColor: Colors.white,
                    onPressed: () => context.push(AppRoutes.subscriptionPlans),
                  )
                : null,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isPlacingOrder = false);
    }
  }
}
