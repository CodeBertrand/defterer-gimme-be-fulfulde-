import 'package:defterer_gimme/main.dart';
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

  testWidgets('User can favorite a hymn and view it in Favorites filter', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Yesu yidi bikkon fu'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.text('Cantiques'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favoris (1)'));
    await tester.pumpAndSettle();

    expect(find.text('Yesu yidi bikkon fu'), findsOneWidget);
    expect(find.text('Dum seyo tokkago lawol'), findsNothing);
  });
}
