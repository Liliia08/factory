
import 'package:wordfactory2/data/dto/definitions.dart';

class Meanings {
  final String partOfSpeech;
  final List<Definitions> definitions;


  const Meanings({
    required this.partOfSpeech,
    required this.definitions,
  });

  factory Meanings.fromJson(Map<String, dynamic> json) {
    return Meanings(
      partOfSpeech: json['partOfSpeech'] ?? '',
      definitions: (json['definitions'] as List<dynamic>)
          .map((definitions) => Definitions.fromJson(definitions as Map<String, dynamic>))
          .toList(),
    );
  }
}

//   factory Meanings.fromJson(Map<String, dynamic> json) {
//     return switch (json) {
//       {
//       'partOfSpeech': String partOfSpeech ,
//       'definition': List<Definitions> definitions,
//
//       } =>
//           Meanings(
//             partOfSpeech: partOfSpeech,
//             definitions: definitions,
//           ),
//       _ => throw const FormatException('Failed to load album.'),
//     };
//   }
// }