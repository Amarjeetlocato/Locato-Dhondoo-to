import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:geolocator/geolocator.dart';
import 'package:locato/core/services/geocoding_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/location_test.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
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
  bool _isGettingLocation = false;
  String _fulfillmentType = 'HOME_DELIVERY'; // 'HOME_DELIVERY' or 'SELF_PICKUP'

  Future<void> _useCurrentLocation() async {
    setState(() => _isGettingLocation = true);
    try {
      final pos = await ref.read(locationServiceProvider.notifier).getCurrentLocation(
        fallbackToDefault: false,
        forceGps: true,
        accuracy: LocationAccuracy.bestForNavigation,
        targetAccuracyMeters: 20.0,
      );
      if (pos != null &&
          LocationService.isValidCoordinate(pos.latitude, pos.longitude) &&
          !LocationService.isDefaultLocation(pos.latitude, pos.longitude)) {
        _selectedLat = pos.latitude;
        _selectedLng = pos.longitude;
        final addr = await ref.read(geocodingServiceProvider).reverseGeocode(pos.latitude, pos.longitude);
        if (!mounted) return;
        setState(() {
          if (_addressController.text.trim().isEmpty || _addressController.text.startsWith('GPS:')) {
            _addressController.text = (addr?.formattedAddress.isNotEmpty == true)
                ? addr!.formattedAddress
                : 'GPS: ${pos.latitude.toStringAsFixed(6)}, ${pos.longitude.toStringAsFixed(6)}';
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.exactDeliveryGpsCaptured(pos.accuracy.round()))),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.gpsWeakTapPin)),
        );
      }
    } catch (_) {
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<void> _pickDeliveryLocationOnMap() async {
    final res = await LocationTestScreen.showModalPicker(
      context,
      initialLat: _selectedLat,
      initialLng: _selectedLng,
    );
    if (res != null && mounted) {
      setState(() {
        _selectedLat = res.latitude;
        _selectedLng = res.longitude;
        if (res.fullAddress.isNotEmpty) {
          _addressController.text = res.fullAddress;
        }
      });
      ref.read(locationServiceProvider.notifier).setManualLocation(
        latitude: res.latitude,
        longitude: res.longitude,
        areaLabel: res.fullAddress,
      );
    }
  }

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
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  context.go('/explore');
                }
              },
            ),
            title: Text(l10n.shoppingCart, style: const TextStyle(fontWeight: FontWeight.bold)),
            centerTitle: true,
          ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.lock_outline, size: 64, color: Colors.blueAccent),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.authRequired,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.loginToViewCart,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/login'),
                    icon: const Icon(Icons.login),
                    label: Text(l10n.loginRegisterBtn, style: const TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
            tooltip: 'Back to Explore',
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                context.go('/explore');
              }
            },
          ),
          title: Text(l10n.shoppingCart, style: const TextStyle(fontWeight: FontWeight.bold)),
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
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: _buildEmptyCart(),
                ),
              );
            }

            // Group items by shopId
            final Map<String, List<CartItem>> groupedItems = {};
            for (var item in items) {
              final rawShopId = item.shopId.trim();
              final validShopId = (rawShopId.isNotEmpty && rawShopId != 'null') ? rawShopId : 'GENERAL_SHOP';
              groupedItems.putIfAbsent(validShopId, () => []).add(item);
            }

            return ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              padding: const EdgeInsets.all(16),
              itemCount: groupedItems.keys.length + 1,
              itemBuilder: (context, index) {
                if (index == groupedItems.keys.length) {
                  return const AppFooter();
                }
                final shopId = groupedItems.keys.elementAt(index);
                final shopItems = groupedItems[shopId]!;
                return _buildShopSection(shopId, shopItems);
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Center(child: Text(ErrorTranslator.translate(context, e.toString()))),
            ),
          ),
        ),
      ),
    ),
    );
  }

  Widget _buildEmptyCart() {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(l10n.cartEmpty, style: TextStyle(fontSize: 18, color: Colors.grey[600])),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go('/explore'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white),
            child: Text(l10n.startShopping.toUpperCase()),
          ),
        ],
      ),
    );
  }

  Widget _buildShopSection(String shopId, List<CartItem> items) {
    final double shopTotal = items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: UniversalShopPreviewCard(
              shopId: shopId,
              compact: true,
              disableTap: true,
            ),
          ),
          ...items.map((item) => _buildCartItem(item)),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Shop Subtotal:', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                Text('₹${shopTotal.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openCheckoutBottomSheet(shopId, items),
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: Text('PROCEED TO CHECKOUT (₹${shopTotal.toStringAsFixed(2)})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openCheckoutBottomSheet(String shopId, List<CartItem> shopItems) {
    final l10n = AppLocalizations.of(context)!;
    final double shopTotal = shopItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (modalContext, setModalState) {
            final isHomeDelivery = _fulfillmentType == 'HOME_DELIVERY';

            Future<void> modalUseCurrentLocation() async {
              setModalState(() => _isGettingLocation = true);
              try {
                final pos = await ref.read(locationServiceProvider.notifier).getCurrentLocation(
                  fallbackToDefault: false,
                  forceGps: true,
                  accuracy: LocationAccuracy.bestForNavigation,
                  targetAccuracyMeters: 20.0,
                );
                if (pos != null &&
                    LocationService.isValidCoordinate(pos.latitude, pos.longitude) &&
                    !LocationService.isDefaultLocation(pos.latitude, pos.longitude)) {
                  _selectedLat = pos.latitude;
                  _selectedLng = pos.longitude;
                  final addr = await ref.read(geocodingServiceProvider).reverseGeocode(pos.latitude, pos.longitude);
                  if (modalContext.mounted) {
                    setModalState(() {
                      if (_addressController.text.trim().isEmpty || _addressController.text.startsWith('GPS:')) {
                        _addressController.text = (addr?.formattedAddress.isNotEmpty == true)
                            ? addr!.formattedAddress
                            : 'GPS: ${pos.latitude.toStringAsFixed(6)}, ${pos.longitude.toStringAsFixed(6)}';
                      }
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(context.l10n.exactDeliveryGpsCaptured(pos.accuracy.round()))),
                    );
                  }
                }
              } catch (_) {
              } finally {
                if (modalContext.mounted) setModalState(() => _isGettingLocation = false);
              }
            }

            Future<void> modalPickLocationOnMap() async {
              final res = await LocationTestScreen.showModalPicker(
                context,
                initialLat: _selectedLat,
                initialLng: _selectedLng,
              );
              if (res != null && modalContext.mounted) {
                setModalState(() {
                  _selectedLat = res.latitude;
                  _selectedLng = res.longitude;
                  if (res.fullAddress.isNotEmpty) {
                    _addressController.text = res.fullAddress;
                  }
                });
              }
            }

            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 16,
                bottom: MediaQuery.of(modalContext).viewInsets.bottom + 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Checkout Order',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(modalContext),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    UniversalShopPreviewCard(
                      shopId: shopId,
                      compact: true,
                      disableTap: true,
                    ),
                    const SizedBox(height: 16),

                    // Fulfillment Mode Toggle
                    Row(
                      children: [
                        Expanded(
                          child: ChoiceChip(
                            label: const Text('Home Delivery 🚗💨', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            selected: isHomeDelivery,
                            onSelected: (val) {
                              if (val) setModalState(() => _fulfillmentType = 'HOME_DELIVERY');
                            },
                            selectedColor: Colors.blue.shade100,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ChoiceChip(
                            label: const Text('Self-Pickup 🏪', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            selected: !isHomeDelivery,
                            onSelected: (val) {
                              if (val) setModalState(() => _fulfillmentType = 'SELF_PICKUP');
                            },
                            selectedColor: Colors.amber.shade100,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Address Input (Only required for Home Delivery)
                    if (isHomeDelivery) ...[
                      TextField(
                        controller: _addressController,
                        decoration: InputDecoration(
                          hintText: '${l10n.deliveryAddress} *',
                          prefixIcon: const Icon(Icons.location_on_outlined),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.pin_drop_outlined,
                                  color: _selectedLat != null ? Colors.deepOrange : Colors.blueGrey,
                                ),
                                tooltip: 'Pin Delivery Location on Map',
                                onPressed: modalPickLocationOnMap,
                              ),
                              IconButton(
                                icon: _isGettingLocation
                                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                                    : Icon(
                                        _selectedLat != null ? Icons.my_location : Icons.location_searching,
                                        color: _selectedLat != null ? Colors.green : Colors.blue,
                                      ),
                                tooltip: 'Use Current GPS Location',
                                onPressed: modalUseCurrentLocation,
                              ),
                            ],
                          ),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ] else ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber.shade300),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.storefront, color: Colors.amber),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Self-Pickup Selected: Visit store directly to collect your order. No delivery fee! 🏪',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    TextField(
                      controller: _noteController,
                      decoration: InputDecoration(
                        hintText: l10n.addNote,
                        prefixIcon: const Icon(Icons.note_alt_outlined),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Price Summary
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isHomeDelivery ? 'Items Total' : l10n.totalAmount,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '₹${shopTotal.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    AutoSemantics(
                      label: 'place_order_button',
                      isButton: true,
                      child: ElevatedButton(
                        onPressed: _isPlacingOrder
                            ? null
                            : () async {
                                Navigator.pop(modalContext);
                                await _handlePlaceOrder();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 54),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: _isPlacingOrder
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Text(
                                isHomeDelivery ? 'CONFIRM & PLACE ORDER 🚗💨' : 'PLACE PICKUP ORDER 🏪',
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCartItem(CartItem item) {
    final updatingSet = ref.watch(cartUpdatingItemsProvider);
    final isUpdating = updatingSet.contains(item.id) || updatingSet.contains(item.productId);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CommonNetworkImage(
              imageUrl: item.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.productName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text('₹${item.price}', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildQtyBtn(Icons.remove, isUpdating ? null : () {
                      ref.read(cartControllerProvider.notifier).updateQuantity(
                        item.id, 
                        item.quantity - 1,
                        productId: item.productId,
                        shopId: item.shopId,
                        productName: item.productName,
                        imageUrl: item.imageUrl ?? '',
                        price: item.price,
                      );
                    }, isUpdating: isUpdating),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: isUpdating 
                          ? const SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2))
                          : Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                    _buildQtyBtn(Icons.add, isUpdating ? null : () {
                      ref.read(cartControllerProvider.notifier).updateQuantity(
                        item.id, 
                        item.quantity + 1,
                        productId: item.productId,
                        shopId: item.shopId,
                        productName: item.productName,
                        imageUrl: item.imageUrl ?? '',
                        price: item.price,
                      );
                    }, isUpdating: isUpdating),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.delete_outline, color: isUpdating ? Colors.grey : Colors.red),
                      onPressed: isUpdating ? null : () => ref.read(cartControllerProvider.notifier).removeItem(item.id, productId: item.productId),
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(8),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback? onTap, {bool isUpdating = false}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: isUpdating ? Colors.grey[200]! : Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: isUpdating ? Colors.grey : Colors.black87),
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
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel.toUpperCase())),
          TextButton(
            onPressed: () {
              ref.read(cartControllerProvider.notifier).clearCart();
              context.pop();
            },
            child: Text(l10n.delete.toUpperCase(), style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _handlePlaceOrder() async {
    final l10n = AppLocalizations.of(context)!;
    final isHomeDelivery = _fulfillmentType == 'HOME_DELIVERY';

    if (isHomeDelivery && _addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.enterAddress)));
      return;
    }

    final deliveryAddress = isHomeDelivery ? _addressController.text.trim() : 'SELF_PICKUP_STORE';

    setState(() => _isPlacingOrder = true);
    try {
      if (isHomeDelivery && (_selectedLat == null || _selectedLng == null)) {
        final meta = ref.read(activeLocationMetaProvider);
        if (meta != null && LocationService.isValidCoordinate(meta.latitude, meta.longitude)) {
          _selectedLat = meta.latitude;
          _selectedLng = meta.longitude;
        } else {
          try {
            final pos = await ref.read(locationServiceProvider.notifier).getCurrentLocation(
              fallbackToDefault: false,
              forceGps: false,
              maxWait: const Duration(seconds: 2),
            );
            if (pos != null &&
                LocationService.isValidCoordinate(pos.latitude, pos.longitude) &&
                !LocationService.isDefaultLocation(pos.latitude, pos.longitude)) {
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
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.orderPlacedSuccess)));
        ref.read(cartControllerProvider.notifier).fetchCart(isBackground: true);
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
            content: Text('${l10n.orderFailed}: ${ErrorTranslator.translate(context, errText)}'),
            backgroundColor: isLimitError ? Colors.amber.shade900 : null,
            action: isLimitError
                ? SnackBarAction(
                    label: 'UPGRADE PLAN ⚡',
                    textColor: Colors.amber.shade100,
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
