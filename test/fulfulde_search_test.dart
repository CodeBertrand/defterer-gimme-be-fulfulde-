import 'package:defterer_gimme/core/utils/fulfulde_normalizer.dart';
import 'package:defterer_gimme/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('FulfuldeNormalizer maps hooked characters to ASCII equivalents', () {
    expect(FulfuldeNormalizer.normalize('Laamɗo'), 'laamdo');
    expect(FulfuldeNormalizer.normalize('Ɓiɗɗo'), 'biddo');
    expect(FulfuldeNormalizer.normalize('Ƴamɗe'), 'yamde');
    expect(FulfuldeNormalizer.normalize('Ŋari'), 'nari');
  });

  testWidgets('Search filters by scope and shows matching lyric snippets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DeftereGimmeApp());
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.tap(searchField);
    await tester.pumpAndSettle();

    // Barre Fulfuldé + filtres de portée visibles
    expect(find.text('ɗ'), findsOneWidget);
    expect(find.text('Titre'), findsOneWidget);

    // "laamdo" apparaît dans les paroles du cantique 1, mais pas dans son titre
    await tester.enterText(searchField, 'laamdo');
    await tester.pumpAndSettle();

    expect(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'), findsOneWidget);
    expect(find.textContaining('Laamɗo yurmeende'), findsOneWidget);

    // Basculer sur le filtre "Titre" uniquement -> aucun titre ne contient "laamdo"
    await tester.tap(find.text('Titre'));
    await tester.pumpAndSettle();

    expect(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'), findsNothing);
    expect(
      find.text('Aucun cantique trouvé pour cette recherche.'),
      findsOneWidget,
    );
  });
}
