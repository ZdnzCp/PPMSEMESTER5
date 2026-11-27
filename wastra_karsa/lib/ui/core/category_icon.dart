import 'package:flutter/material.dart';
import 'package:wastra_karsa/domain/models/cultural_event.dart';

/// Ikon untuk setiap kategori event (domain tetap bebas dari Flutter).
extension EventCategoryIcon on EventCategory {
  IconData get icon => switch (this) {
        EventCategory.pertunjukan => Icons.theater_comedy,
        EventCategory.pameran => Icons.museum,
        EventCategory.kuliner => Icons.restaurant,
        EventCategory.kerajinan => Icons.handyman,
        EventCategory.literasi => Icons.menu_book,
      };
}
