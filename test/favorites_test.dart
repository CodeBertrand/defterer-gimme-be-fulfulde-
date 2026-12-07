import 'package:defterer_gimme/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('User can favorite a hymn and view it in Favorites filter', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DeftereGimmeApp());
    await tester.pumpAndSettle();

    // Ouvrir le premier cantique
    await tester.tap(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'));
    await tester.pumpAndSettle();

    // Ajouter aux favoris
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite), findsOneWidget);

    // Revenir à la liste via le bouton retour éditorial
    await tester.tap(find.text('Cantiques'));
    await tester.pumpAndSettle();

    // Filtrer sur les Favoris via la pilule
    await tester.tap(find.text('Favoris (1)'));
    await tester.pumpAndSettle();

    expect(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'), findsOneWidget);
    expect(find.text('Mawnine Allah, Tagɗo men'), findsNothing);
  });
}
