import 'package:shared_preferences/shared_preferences.dart';

/// Repository for managing subscription persistence via SharedPreferences.
///
/// Stores subscription plan type and purchase date.
class SubscriptionRepository {
  static const _keyIsSubscribed = 'is_subscribed';
  static const _keyPlan = 'subscription_plan';
  static const _keyPurchasedAt = 'subscription_purchased_at';

  final SharedPreferences _prefs;

  SubscriptionRepository({required SharedPreferences prefs}) : _prefs = prefs;

  /// Returns `true` if the user has an active subscription.
  bool get isSubscribed => _prefs.getBool(_keyIsSubscribed) ?? false;

  /// Returns the subscription plan name, or `null` if not subscribed.
  String? get plan => _prefs.getString(_keyPlan);

  /// Returns the purchase date, or `null` if not subscribed.
  DateTime? get purchasedAt {
    final ms = _prefs.getInt(_keyPurchasedAt);
    return ms != null ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  /// Saves a subscription with the given [plan] ('monthly' or 'yearly').
  Future<void> subscribe(String plan) async {
    await _prefs.setBool(_keyIsSubscribed, true);
    await _prefs.setString(_keyPlan, plan);
    await _prefs.setInt(
      _keyPurchasedAt,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  /// Clears the subscription data (for testing / reset).
  Future<void> clearSubscription() async {
    await _prefs.remove(_keyIsSubscribed);
    await _prefs.remove(_keyPlan);
    await _prefs.remove(_keyPurchasedAt);
  }
}
