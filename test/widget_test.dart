import 'package:defterer_gimme/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App displays hymn catalog and bottom navigation tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DeftereGimmeApp());
    await tester.pumpAndSettle();

    expect(find.text('Deftere Gimɗi'), findsOneWidget);
    expect(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'), findsOneWidget);
    expect(find.text('Cantiques'), findsOneWidget);
    expect(find.text('Favoris'), findsOneWidget);
    expect(find.text('Paramètres'), findsOneWidget);

    await tester.tap(find.text('Favoris'));
    await tester.pumpAndSettle();

    expect(
      find.text('Vos cantiques favoris apparaîtront ici.'),
      findsOneWidget,
    );
  });
}
