import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'cart_home_delivery_widget.dart';
import 'cart_self_pickup_widget.dart';

class CartFulfillmentToggleWidget extends StatelessWidget {
  final String fulfillmentType;
  final ValueChanged<String> onFulfillmentTypeChanged;
  final TextEditingController addressController;

  const CartFulfillmentToggleWidget({
    super.key,
    required this.fulfillmentType,
    required this.onFulfillmentTypeChanged,
    required this.addressController,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isHomeDelivery = fulfillmentType == 'HOME_DELIVERY';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: ChoiceChip(
                label: Text(l10n.homeDelivery,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 12)),
                selected: isHomeDelivery,
                onSelected: (val) {
                  if (val) onFulfillmentTypeChanged('HOME_DELIVERY');
                },
                selectedColor: Colors.blue.shade100,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ChoiceChip(
                label: Text(l10n.selfPickup,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 12)),
                selected: !isHomeDelivery,
                onSelected: (val) {
                  if (val) onFulfillmentTypeChanged('SELF_PICKUP');
                },
                selectedColor: Colors.amber.shade100,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (isHomeDelivery)
          CartHomeDeliveryWidget(addressController: addressController)
        else
          const CartSelfPickupWidget(),
      ],
    );
  }
}
