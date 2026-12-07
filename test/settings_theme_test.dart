import 'package:defterer_gimme/main.dart';
import 'package:defterer_gimme/ui/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const DeftereGimmeApp());
  await tester.runAsync(() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
  });
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Settings adjust font size and switch reading theme', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Taille de police (18 pt)'), findsOneWidget);

    await tester.tap(find.text('A+'));
    await tester.pumpAndSettle();

    expect(find.text('Taille de police (20 pt)'), findsOneWidget);

    await tester.tap(find.text('Sépia'));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(SettingsScreen));
    expect(Theme.of(context).scaffoldBackgroundColor, const Color(0xFFF2E9D8));
  });
}
