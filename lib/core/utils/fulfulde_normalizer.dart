class FulfuldeNormalizer {
  const FulfuldeNormalizer._();

  static String normalize(String input) {
    return input
        .toLowerCase()
        .replaceAll('ɓ', 'b')
        .replaceAll('ɗ', 'd')
        .replaceAll('ƴ', 'y')
        .replaceAll('ŋ', 'n')
        .replaceAll('’', "'")
        .trim();
  }
}
