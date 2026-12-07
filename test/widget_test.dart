import 'package:defterer_gimme/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App displays catalog, navigates tabs, and opens hymn reader', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DeftereGimmeApp());
    await tester.pumpAndSettle();

    expect(find.text('Deftere Gimɗi'), findsOneWidget);
    expect(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'), findsOneWidget);

    await tester.tap(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'));
    await tester.pumpAndSettle();

    expect(find.text('Cantique 1'), findsOneWidget);
    expect(find.textContaining('Subaka law min ngetta ma'), findsOneWidget);
  });
}
