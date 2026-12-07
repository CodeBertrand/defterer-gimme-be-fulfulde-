import 'package:defterer_gimme/main.dart';
import 'package:defterer_gimme/ui/widgets/numeric_jump_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const DeftereGimmeApp());
  await tester.runAsync(() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
  });
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Numeric keypad jumps directly to Fulfulde hymn', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.byIcon(Icons.dialpad));
    await tester.pumpAndSettle();

    final digitTwoButton = find.descendant(
      of: find.byType(NumericJumpModal),
      matching: find.text('2'),
    );
    await tester.tap(digitTwoButton);
    await tester.pumpAndSettle();

    expect(find.text('#2 — Dum seyo tokkago lawol'), findsOneWidget);

    await tester.tap(find.text('Ouvrir'));
    await tester.pumpAndSettle();

    expect(find.text('Cantiques'), findsOneWidget);
    expect(find.text('Dum seyo tokkago lawol'), findsOneWidget);
  });
}
