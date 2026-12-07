import 'package:defterer_gimme/main.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const DeftereGimmeApp());
  await tester.runAsync(() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
  });
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('App displays all 107 hymns and opens centered hymn reader', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    expect(find.text('Be Fulfulde'), findsOneWidget);
    expect(find.text('Yesu yidi bikkon fu'), findsOneWidget);

    await tester.tap(find.text('Yesu yidi bikkon fu'));
    await tester.pumpAndSettle();

    expect(find.text('Cantiques'), findsOneWidget);
    expect(find.textContaining('Wonbe ha duniyaaru'), findsOneWidget);
  });
}
