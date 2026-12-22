import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:first_iti_project/core/di/injection_container.dart';
import 'package:first_iti_project/core/utils/price_helper.dart';
import 'package:first_iti_project/main.dart';

void main() {
  setUp(() async {
    await sl.reset();
  });

  test('PriceHelper generates deterministic formatted prices', () {
    final p1 = PriceHelper.priceFromId('52772');
    final p2 = PriceHelper.priceFromId('52772');
    expect(p1, equals(p2));
    expect(p1, greaterThan(0));
    expect(PriceHelper.format(3.0), equals(r'$3.00'));
  });

  testWidgets('App boots to SplashScreen with GetIt DI', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await initDependencies(prefsOverride: prefs);

    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });
}
