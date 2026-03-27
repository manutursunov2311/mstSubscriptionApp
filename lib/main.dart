import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'subscription/subscription_cubit.dart';
import 'subscription/subscription_repository.dart';

/// Entry point.
///
/// Initializes SharedPreferences, creates the [SubscriptionRepository]
/// and [SubscriptionCubit], then checks subscription status before
/// running the app.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final repository = SubscriptionRepository(prefs: prefs);
  final cubit = SubscriptionCubit(repository: repository)..checkSubscription();

  runApp(App(subscriptionCubit: cubit));
}
