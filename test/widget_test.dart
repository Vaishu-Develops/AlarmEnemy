import 'package:flutter_test/flutter_test.dart';
import 'package:alarm_enemy/main.dart';

void main() {
  testWidgets('AlarmEnemy core journey smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AlarmEnemyApp());
    await tester.pump(const Duration(milliseconds: 400));

    // 1. Verify Home Dashboard
    expect(find.text('AlarmEnemy'), findsOneWidget);
    expect(find.text('5:30 AM'), findsOneWidget);
    expect(find.text('TEST RING'), findsOneWidget);

    // 2. Switch to ENEMIES tab
    await tester.tap(find.text('ENEMIES'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Enemy Pairing'), findsOneWidget);

    // 3. Switch to FEED tab
    await tester.tap(find.text('FEED'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Proof & Snitch Feed'), findsOneWidget);

    // 4. Switch to PRO tab
    await tester.tap(find.text('PRO'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('ALARMENEMY // PRO'), findsOneWidget);

    // 5. Return to ALARMS tab and open TEST RING
    await tester.tap(find.text('ALARMS'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('TEST RING'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('PHOTO PROOF HUD'), findsOneWidget);
    expect(find.text('MATH KEYPAD'), findsOneWidget);

    // 6. Switch to MATH KEYPAD and enter 357 + OK
    await tester.tap(find.text('MATH KEYPAD'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('5'));
    await tester.tap(find.text('7'));
    await tester.tap(find.text('OK'));
    await tester.pump(const Duration(milliseconds: 600));
  });
}
