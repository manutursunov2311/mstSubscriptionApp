import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../subscription/subscription_cubit.dart';
import '../subscription/subscription_state.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/paywall/paywall_screen.dart';
import '../features/home/home_screen.dart';

/// Application router with declarative redirect logic.
///
/// If the user is subscribed → redirect to /home.
/// Otherwise → start at /onboarding.
class AppRouter {
  final SubscriptionCubit subscriptionCubit;

  AppRouter({required this.subscriptionCubit});

  late final GoRouter router = GoRouter(
    initialLocation: '/onboarding',
    refreshListenable: GoRouterRefreshStream(subscriptionCubit.stream),
    redirect: (context, state) {
      final subState = subscriptionCubit.state;
      final isOnboarding = state.matchedLocation == '/onboarding';
      final isPaywall = state.matchedLocation == '/paywall';

      // If subscribed, always go to home
      if (subState is Subscribed) {
        if (isOnboarding || isPaywall) return '/home';
        return null;
      }

      // If not subscribed and trying to access home, redirect to onboarding
      if (subState is NotSubscribed &&
          state.matchedLocation == '/home') {
        return '/onboarding';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const OnboardingScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: '/paywall',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const PaywallScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(0.0, 1.0);
            const end = Offset.zero;
            final tween = Tween(begin: begin, end: end)
                .chain(CurveTween(curve: Curves.easeOutCubic));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const HomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(curve: Curves.easeIn).animate(animation),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.95, end: 1.0)
                    .chain(CurveTween(curve: Curves.easeOutCubic))
                    .animate(animation),
                child: child,
              ),
            );
          },
        ),
      ),
    ],
  );
}

/// Converts a Cubit [Stream] into a [ChangeNotifier] for GoRouter's
/// `refreshListenable`.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final dynamic _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
