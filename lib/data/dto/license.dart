class License {
  final String name;
  final String url;

  const License({required this.name, required this.url});

  factory License.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'name': String name, 'url': String url} => License(name: name, url: url),
      _ => throw const FormatException('Failed to get license.'),
    };
  }
}
