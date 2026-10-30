import 'package:flutter/material.dart';

/// Kategori seminar / workshop.
enum EventCategory {
  ai('AI', Icons.psychology_alt_rounded, Color(0xFF6750A4)),
  mobile('Mobile', Icons.phone_android_rounded, Color(0xFF1E88E5)),
  iot('IoT', Icons.sensors_rounded, Color(0xFF2E7D32)),
  cybersecurity('Cybersecurity', Icons.shield_rounded, Color(0xFFC62828));

  const EventCategory(this.label, this.icon, this.color);
  final String label;
  final IconData icon;
  final Color color;
}

enum EventType {
  seminar('Seminar'),
  workshop('Workshop');

  const EventType(this.label);
  final String label;
}

/// Model data seminar / workshop.
class EventItem {
  EventItem({
    required this.id,
    required this.title,
    required this.speaker,
    required this.category,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.time,
    required this.venue,
    required this.description,
    required this.price,
    required this.quota,
    this.registered = 0,
  });

  final String id;
  final String title;
  final String speaker;
  final EventCategory category;
  final EventType type;
  final DateTime startDate;
  final DateTime endDate;
  final String time;
  final String venue;
  final String description;
  final int price; // dalam Rupiah, 0 = gratis
  final int quota;
  int registered;

  int get remaining => quota - registered;
  bool get isFull => remaining <= 0;
  bool get isFree => price == 0;
  bool get isMultiDay => !_sameDay(startDate, endDate);

  String get dateLabel => isMultiDay
      ? '${formatTanggal(startDate, short: true)} - ${formatTanggal(endDate, short: true)} ${endDate.year}'
      : formatTanggal(startDate);

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

const _bulan = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli',
  'Agustus', 'September', 'Oktober', 'November', 'Desember',
];

/// Contoh: 14 November 2026 (atau 14 Nov jika [short]).
String formatTanggal(DateTime d, {bool short = false}) {
  final bln = _bulan[d.month - 1];
  return short ? '${d.day} ${bln.substring(0, 3)}' : '${d.day} $bln ${d.year}';
}
