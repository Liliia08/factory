import 'package:wordfactory2/data/dto/word.dart';

class Word_def {
   final Word word;

 const Word_def({
   required this.word,
 });

  factory Word_def.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
      'word': Word word
      } =>
          Word_def(
            word: word,
          ),
      _ => throw const FormatException('Failed to load album.'),
    };
  }
}
