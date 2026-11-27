/// Kategori event budaya.
enum EventCategory {
  pertunjukan('Pertunjukan'),
  pameran('Pameran'),
  kuliner('Kuliner'),
  kerajinan('Kerajinan'),
  literasi('Literasi');

  const EventCategory(this.label);

  /// Nama yang tampil di UI.
  final String label;

  /// Ubah teks JSON (mis. "kuliner") menjadi enum.
  static EventCategory fromName(String name) =>
      values.firstWhere((c) => c.name == name);
}

/// Data utama: event budaya resmi dari penyelenggara.
class CulturalEvent {
  const CulturalEvent({
    required this.id,
    required this.title,
    required this.category,
    required this.city,
    required this.venue,
    required this.date,
    required this.description,
    required this.price,
  });

  final String id;
  final String title;
  final EventCategory category;
  final String city;
  final String venue;
  final DateTime date;
  final String description;

  /// Harga tiket dalam rupiah.
  final int price;

  factory CulturalEvent.fromJson(Map<String, dynamic> json) {
    return CulturalEvent(
      id: json['id'] as String,
      title: json['title'] as String,
      category: EventCategory.fromName(json['category'] as String),
      city: json['city'] as String,
      venue: json['venue'] as String,
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String,
      price: json['price'] as int,
    );
  }
}
