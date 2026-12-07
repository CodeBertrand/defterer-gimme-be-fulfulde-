import 'package:defterer_gimme/main.dart';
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
  testWidgets('Search filters by scope and shows matching lyric snippets', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    final searchField = find.byType(TextField);
    await tester.tap(searchField);
    await tester.pumpAndSettle();

    await tester.enterText(searchField, 'bikkon');
    await tester.pumpAndSettle();

    expect(find.text('Yesu yidi bikkon fu'), findsOneWidget);
    expect(find.text('Dum seyo tokkago lawol'), findsNothing);

    await tester.tap(find.text('Paroles'));
    await tester.pumpAndSettle();

    await tester.enterText(searchField, 'duniyaaru');
    await tester.pumpAndSettle();

    expect(find.text('Yesu yidi bikkon fu'), findsOneWidget);
  });
}
