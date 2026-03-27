import 'package:flutter_bloc/flutter_bloc.dart';
import 'subscription_repository.dart';
import 'subscription_state.dart';

/// Cubit that manages subscription lifecycle.
///
/// Handles checking stored subscription status on app launch
/// and emulating purchases.
class SubscriptionCubit extends Cubit<SubscriptionState> {
  final SubscriptionRepository _repository;

  SubscriptionCubit({required SubscriptionRepository repository})
      : _repository = repository,
        super(const SubscriptionInitial());

  /// Checks stored subscription status.
  /// Called once at app startup.
  void checkSubscription() {
    if (_repository.isSubscribed) {
      emit(Subscribed(
        plan: _repository.plan ?? 'unknown',
        purchasedAt: _repository.purchasedAt ?? DateTime.now(),
      ));
    } else {
      emit(const NotSubscribed());
    }
  }

  /// Emulates a subscription purchase with a short delay.
  Future<void> purchase(String plan) async {
    emit(const SubscriptionLoading());

    // Simulate network / billing delay
    await Future.delayed(const Duration(milliseconds: 1500));

    await _repository.subscribe(plan);

    emit(Subscribed(
      plan: plan,
      purchasedAt: DateTime.now(),
    ));
  }

  /// Resets subscription (for testing).
  Future<void> reset() async {
    await _repository.clearSubscription();
    emit(const NotSubscribed());
  }
}
