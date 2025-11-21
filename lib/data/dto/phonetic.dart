// import 'package:wordfactory2/data/dto/license.dart';
//
// class Phonetic {
//   final String text;
//   final String audio;
//   final String sourceUrl;
//   final License license;
//
//   const Phonetic({
//     required this.text,
//     required this.audio,
//     required this.sourceUrl,
//     required this.license,
//   });
//
//   factory Phonetic.fromJson(Map<String, dynamic> json) {
//     return switch (json) {
//       {
//         'text': String text,
//         'audio': String audio,
//         'sourceUrl': String sourceUrl,
//         'license': License license,
//       } =>
//         Phonetic(
//           text: text,
//           audio: audio,
//           sourceUrl: sourceUrl,
//           license: license,
//         ),
//       _ => throw const FormatException('Failed to load album.'),
//     };
//   }
// }
