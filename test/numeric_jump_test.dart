import 'package:defterer_gimme/main.dart';
import 'package:defterer_gimme/ui/widgets/numeric_jump_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Numeric keypad jumps directly to Fulfulde or H&L hymn', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DeftereGimmeApp());
    await tester.pumpAndSettle();

    // Ouvrir le pavé numérique
    await tester.tap(find.byIcon(Icons.dialpad));
    await tester.pumpAndSettle();

    // Cibler uniquement la touche '2' dans la modale
    final digitTwoButton = find.descendant(
      of: find.byType(NumericJumpModal),
      matching: find.text('2'),
    );
    await tester.tap(digitTwoButton);
    await tester.pumpAndSettle();

    expect(find.text('#2 — Mawnine Allah, Tagɗo men'), findsOneWidget);

    await tester.tap(find.text('Ouvrir'));
    await tester.pumpAndSettle();

    expect(find.text('Cantiques'), findsOneWidget);
    expect(find.text('Mawnine Allah, Tagɗo men'), findsOneWidget);
  });
}
