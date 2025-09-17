class GermanWord {
  final String word;
  final String pronunciation;
  final String? meaningVi;

  GermanWord({required this.word, required this.pronunciation, this.meaningVi});

  factory GermanWord.fromJson(Map<String, dynamic> json) {
    return GermanWord(
      word: json['word'] as String,
      pronunciation: json['pronunciation'] as String,
      meaningVi: json['meaning_vi'] as String?,
    );
  }
}
