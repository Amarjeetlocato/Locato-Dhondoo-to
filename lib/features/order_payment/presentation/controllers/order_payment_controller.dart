import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import '../../domain/entities/order_payment_details.dart';
import '../../domain/repositories/order_payment_repository.dart';
import '../../data/repositories/order_payment_repository_impl.dart';

final orderPaymentRepositoryProvider = Provider<OrderPaymentRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return OrderPaymentRepositoryImpl(dio);
});

class OrderPaymentState {
  final bool isLoading;
  final OrderPaymentDetails? details;
  final String? error;

  const OrderPaymentState({
    this.isLoading = true,
    this.details,
    this.error,
  });

  OrderPaymentState copyWith({
    bool? isLoading,
    OrderPaymentDetails? details,
    String? error,
  }) {
    return OrderPaymentState(
      isLoading: isLoading ?? this.isLoading,
      details: details ?? this.details,
      error: error ?? this.error,
    );
  }
}

final orderPaymentControllerProvider = NotifierProvider.family<
    OrderPaymentController,
    OrderPaymentState,
    String>(
  (shopId) => OrderPaymentController(shopId),
);

class OrderPaymentController extends Notifier<OrderPaymentState> {
  final String shopId;

  OrderPaymentController(this.shopId);

  @override
  OrderPaymentState build() {
    _loadPaymentDetails();
    return const OrderPaymentState();
  }

  Future<void> _loadPaymentDetails() async {
    final repo = ref.read(orderPaymentRepositoryProvider);
    final cached = repo.getCachedPaymentDetails(shopId);
    if (cached != null) {
      state = state.copyWith(isLoading: false, details: cached);
    }

    try {
      final live = await repo.fetchShopPaymentDetails(shopId);
      if (live != null) {
        state = state.copyWith(isLoading: false, details: live);
      } else if (state.details == null) {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      if (state.details == null) {
        state = state.copyWith(isLoading: false, error: e.toString());
      }
    }
  }
}
