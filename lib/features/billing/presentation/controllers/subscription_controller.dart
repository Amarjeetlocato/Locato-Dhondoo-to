import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/billing/data/repositories/subscription_repository_impl.dart';
import 'package:locato/features/billing/domain/models/billing_plan.dart';
import 'package:locato/features/billing/domain/models/subscription_response.dart';

/// 🔄 Customer Subscriptions Provider
final customerSubscriptionsProvider =
    FutureProvider.family<List<SubscriptionModel>, String>(
        (ref, customerId) async {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return repo.getSubscriptionsByCustomerId(customerId);
});

/// 📜 Active Billing Plans Provider
final activeBillingPlansProvider =
    FutureProvider<List<BillingPlanModel>>((ref) async {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return repo.getActiveBillingPlans();
});

/// ⚡ Subscription Management Controller State
class SubscriptionControllerState {
  final bool isLoading;
  final String? errorMessage;
  final SubscriptionModel? activeSubscription;
  final List<SubscriptionModel> subscriptions;

  const SubscriptionControllerState({
    this.isLoading = false,
    this.errorMessage,
    this.activeSubscription,
    this.subscriptions = const [],
  });

  SubscriptionControllerState copyWith({
    bool? isLoading,
    String? errorMessage,
    SubscriptionModel? activeSubscription,
    List<SubscriptionModel>? subscriptions,
  }) {
    return SubscriptionControllerState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      activeSubscription: activeSubscription ?? this.activeSubscription,
      subscriptions: subscriptions ?? this.subscriptions,
    );
  }
}

final subscriptionControllerProvider = NotifierProvider.family<
    SubscriptionController, SubscriptionControllerState, String>(
  (arg) => SubscriptionController(arg),
);

class SubscriptionController extends Notifier<SubscriptionControllerState> {
  final String customerId;

  SubscriptionController(this.customerId);

  @override
  SubscriptionControllerState build() {
    return const SubscriptionControllerState();
  }

  Future<void> loadSubscriptions() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repo = ref.read(subscriptionRepositoryProvider);
      final subs = await repo.getSubscriptionsByCustomerId(customerId);

      SubscriptionModel? active;
      for (final sub in subs) {
        if (sub.status.toUpperCase() == 'ACTIVE') {
          active = sub;
          break;
        }
      }

      state = state.copyWith(
        isLoading: false,
        subscriptions: subs,
        activeSubscription: active,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load subscriptions: $e',
      );
    }
  }

  Future<bool> pauseSubscription(String subscriptionId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repo = ref.read(subscriptionRepositoryProvider);
      await repo.pauseSubscription(subscriptionId);
      await loadSubscriptions();
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to pause subscription: $e',
      );
      return false;
    }
  }

  Future<bool> cancelSubscription(String subscriptionId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repo = ref.read(subscriptionRepositoryProvider);
      await repo.cancelSubscription(subscriptionId);
      await loadSubscriptions();
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to cancel subscription: $e',
      );
      return false;
    }
  }
}
