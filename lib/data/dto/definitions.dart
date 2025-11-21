class Definitions {
  final String definition;
  final String example;


  const Definitions({
    required this.definition,
    required this.example,
  });

  factory Definitions.fromJson(Map<String, dynamic> json) {
    return Definitions(
      definition: json['definition'] ?? '',
      example: json['example'] ?? '',
    );
  }
}

//   factory Definitions.fromJson(Map<String, dynamic> json) {
//     return switch (json) {
//       {
//       'definition': String definition,
//       'example': String example,
//
//       } =>
//           Definitions(
//             definition: definition,
//             example: example,
//           ),
//       _ => throw const FormatException('Failed to load album.'),
//     };
//   }
// }