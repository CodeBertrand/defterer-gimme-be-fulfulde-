import 'package:defterer_gimme/main.dart';
import 'package:defterer_gimme/ui/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Settings and reader adjust font size and switch reading theme', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DeftereGimmeApp());
    await tester.pumpAndSettle();

    // Aller dans Paramètres
    await tester.tap(find.text('Paramètres'));
    await tester.pumpAndSettle();

    expect(find.text('Taille de police (18 pt)'), findsOneWidget);

    // Augmenter la taille de police
    await tester.tap(find.text('A+'));
    await tester.pumpAndSettle();

    expect(find.text('Taille de police (20 pt)'), findsOneWidget);

    // Basculer en mode Sépia
    await tester.tap(find.text('Sépia'));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(SettingsScreen));
    expect(Theme.of(context).scaffoldBackgroundColor, const Color(0xFFF6EFE0));
  });
}
