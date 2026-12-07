import 'package:defterer_gimme/data/repositories/hymn_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('HymnRepository loads and parses Fulfulde sample hymns', () async {
    final repository = HymnRepository();
    final hymns = await repository.loadHymns();

    expect(hymns, isNotEmpty);
    expect(hymns.first.number, '1');
    expect(hymns.first.title, contains('Ceniiɗo'));
    expect(hymns[1].chorus, isNotNull);
  });
}
