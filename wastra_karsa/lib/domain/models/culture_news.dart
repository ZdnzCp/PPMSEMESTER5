/// Data informasi: kabar budaya untuk fitur Kabar Budaya.
class CultureNews {
  const CultureNews({
    required this.id,
    required this.title,
    required this.summary,
    required this.source,
    required this.publishedAt,
  });

  final String id;
  final String title;
  final String summary;
  final String source;
  final DateTime publishedAt;

  factory CultureNews.fromJson(Map<String, dynamic> json) {
    return CultureNews(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      source: json['source'] as String,
      publishedAt: DateTime.parse(json['publishedAt'] as String),
    );
  }
}
