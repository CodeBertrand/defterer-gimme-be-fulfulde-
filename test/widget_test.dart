import 'package:defterer_gimme/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App displays editorial catalog and opens centered hymn reader', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DeftereGimmeApp());
    await tester.pumpAndSettle();

    expect(find.text('Be Fulfulde'), findsOneWidget);
    expect(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'), findsOneWidget);

    await tester.tap(find.text('Ceniiɗo, Ceniiɗo, Ceniiɗo'));
    await tester.pumpAndSettle();

    expect(find.text('Cantiques'), findsOneWidget);
    expect(find.textContaining('Subaka law min ngetta ma'), findsOneWidget);
  });
}
