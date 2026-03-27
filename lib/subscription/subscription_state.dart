/// Subscription states for the application.
///
/// Uses sealed classes for exhaustive pattern matching.
sealed class SubscriptionState {
  const SubscriptionState();
}

/// Initial state before any checks are performed.
final class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial();
}

/// Loading state while checking or purchasing subscription.
final class SubscriptionLoading extends SubscriptionState {
  const SubscriptionLoading();
}

/// User has an active subscription.
final class Subscribed extends SubscriptionState {
  final String plan; // 'monthly' or 'yearly'
  final DateTime purchasedAt;

  const Subscribed({required this.plan, required this.purchasedAt});
}

/// User does not have a subscription.
final class NotSubscribed extends SubscriptionState {
  const NotSubscribed();
}
