
import 'package:wordfactory2/data/dto/meanings.dart';
import 'Phonetic.dart';
import 'license.dart';

class Word {
  final String word;
  final String phonetic;
  // final String partOfSpeech;
  // final String definitions;
  // final String example;
  //final List<Phonetic> phonetics;
  final List<Meanings> meanings;
  //final License license;
  //final List<String> sourceUrls;

  const Word({
    required this.word,
    required this.phonetic,
    // required this.partOfSpeech,
    // required this.definitions,
    // required this.example,
    // required this.phonetics,
    required this.meanings,
    //required this.license,
    //required this.sourceUrls,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      word: json['word'] ?? '',
      phonetic: json['phonetic'] ?? '',
      meanings: (json['meanings'] as List<dynamic>)
          .map((meaning) => Meanings.fromJson(meaning as Map<String, dynamic>))
          .toList(),
    );
  }
}


//   factory Word.fromJson(Map<String, dynamic> json) {
//     return switch (json) {
//       {
//         'word': String word,
//         'phonetic': String phonetic,
//         //'partOfSpeech': String partOfSpeech,
//         //'definitions': String definitions,
//         //'example': String example,
//         //'phonetics': List<Phonetic> phonetics,
//         'meanings': List<Meanings> meanings,
//         //'license': License license,
//         //'sourceUrls': List<String> sourceUrls,
//       } =>
//         Word(
//           word: word,
//           phonetic: phonetic,
//           //partOfSpeech: partOfSpeech,
//           //definitions: definitions,
//           //example: example,
//           //phonetics: phonetics,
//           meanings: meanings,
//           //license: license,
//           //sourceUrls: sourceUrls,
//         ),
//       _ => throw const FormatException('Failed to load album.'),
//     };
//   }
// }
