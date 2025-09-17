import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/german_word.dart';

class GermanWordsRepository {
  static Future<List<GermanWord>> loadWords() async {
    final String jsonString = await rootBundle.loadString(
      'assets/german_words.json',
    );
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((e) => GermanWord.fromJson(e)).toList();
  }
}
