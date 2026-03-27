import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:subscription_app/app/app.dart';
import 'package:subscription_app/subscription/subscription_cubit.dart';
import 'package:subscription_app/subscription/subscription_repository.dart';

void main() {
  testWidgets('App starts and shows onboarding', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final repository = SubscriptionRepository(prefs: prefs);
    final cubit = SubscriptionCubit(repository: repository)
      ..checkSubscription();

    await tester.pumpWidget(App(subscriptionCubit: cubit));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Premium'), findsOneWidget);
  });
}
