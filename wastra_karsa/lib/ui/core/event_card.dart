import 'package:flutter/material.dart';
import 'package:wastra_karsa/domain/models/cultural_event.dart';
import 'package:wastra_karsa/ui/core/category_icon.dart';
import 'package:wastra_karsa/ui/core/format.dart';

/// Kartu event, dipakai di Beranda dan Jelajahi.
class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});

  final CulturalEvent event;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: Icon(event.category.icon),
        title: Text(event.title),
        subtitle: Text(
          '${event.venue}, ${event.city}\n${formatTanggalJam(event.date)}',
        ),
        isThreeLine: true,
        trailing: Text(
          formatRupiah(event.price),
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}
