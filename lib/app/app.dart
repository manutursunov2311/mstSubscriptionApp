import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../subscription/subscription_cubit.dart';
import 'router.dart';
import 'theme.dart';

/// Root application widget.
///
/// Provides [SubscriptionCubit] to the widget tree and sets up
/// the Material app with GoRouter.
class App extends StatefulWidget {
  final SubscriptionCubit subscriptionCubit;

  const App({super.key, required this.subscriptionCubit});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter(subscriptionCubit: widget.subscriptionCubit);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.subscriptionCubit,
      child: MaterialApp.router(
        title: 'Premium App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: _appRouter.router,
      ),
    );
  }
}
