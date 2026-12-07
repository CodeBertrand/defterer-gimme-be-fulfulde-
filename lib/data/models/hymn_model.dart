class Stanza {
  final int number;
  final String text;

  const Stanza({required this.number, required this.text});

  factory Stanza.fromJson(Map<String, dynamic> json) {
    return Stanza(number: json['number'] as int, text: json['text'] as String);
  }

  Map<String, dynamic> toJson() {
    return {'number': number, 'text': text};
  }
}

class Hymn {
  final int id;
  final String number;
  final String title;
  final String category;
  final int? frenchEquivalent;
  final List<Stanza> stanzas;
  final String? chorus;

  const Hymn({
    required this.id,
    required this.number,
    required this.title,
    required this.category,
    this.frenchEquivalent,
    required this.stanzas,
    this.chorus,
  });

  factory Hymn.fromJson(Map<String, dynamic> json) {
    final stanzasList = (json['stanzas'] as List<dynamic>)
        .map((item) => Stanza.fromJson(item as Map<String, dynamic>))
        .toList();

    return Hymn(
      id: json['id'] as int,
      number: json['number'].toString(),
      title: json['title'] as String,
      category: json['category'] as String,
      frenchEquivalent: json['french_equivalent'] as int?,
      stanzas: stanzasList,
      chorus: json['chorus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'number': number,
      'title': title,
      'category': category,
      'french_equivalent': frenchEquivalent,
      'stanzas': stanzas.map((s) => s.toJson()).toList(),
      'chorus': chorus,
    };
  }
}
