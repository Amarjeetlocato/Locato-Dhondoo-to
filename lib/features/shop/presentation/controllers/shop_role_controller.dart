import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ShopRole { customer, shopkeeper }

final shopRoleControllerProvider =
    NotifierProvider<ShopRoleController, ShopRole>(ShopRoleController.new);

class ShopRoleController extends Notifier<ShopRole> {
  @override
  ShopRole build() {
    // In a real app, this would be fetched from user profile/JWT
    return ShopRole.customer;
  }

  void toggleRole() {
    state =
        state == ShopRole.customer ? ShopRole.shopkeeper : ShopRole.customer;
  }

  void setRole(ShopRole role) {
    state = role;
  }
}
