import 'package:flutter/material.dart';

import '../models/event_item.dart';

/// Kondisi filter untuk daftar seminar.
class EventFilter {
  const EventFilter({
    this.category,
    this.onlyAvailable = false,
    this.onlyFree = false,
  });

  final EventCategory? category;
  final bool onlyAvailable;
  final bool onlyFree;

  /// Filter tambahan (di luar kategori) yang sedang aktif.
  bool get hasExtra => onlyAvailable || onlyFree;

  EventFilter copyWith({
    Object? category = _unset,
    bool? onlyAvailable,
    bool? onlyFree,
  }) =>
      EventFilter(
        category: identical(category, _unset)
            ? this.category
            : category as EventCategory?,
        onlyAvailable: onlyAvailable ?? this.onlyAvailable,
        onlyFree: onlyFree ?? this.onlyFree,
      );

  static const _unset = Object();
}

/// Menampilkan bottom sheet filter; mengembalikan filter baru atau null.
Future<EventFilter?> showFilterBottomSheet(
  BuildContext context,
  EventFilter current,
) {
  return showModalBottomSheet<EventFilter>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _FilterSheet(initial: current),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.initial});
  final EventFilter initial;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late EventFilter _filter = widget.initial;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Filter Acara', style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          Text('Kategori', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Semua'),
                selected: _filter.category == null,
                onSelected: (_) =>
                    setState(() => _filter = _filter.copyWith(category: null)),
              ),
              for (final c in EventCategory.values)
                ChoiceChip(
                  avatar: Icon(c.icon, size: 18, color: c.color),
                  label: Text(c.label),
                  selected: _filter.category == c,
                  onSelected: (_) =>
                      setState(() => _filter = _filter.copyWith(category: c)),
                ),
            ],
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Hanya yang masih ada kursi'),
            value: _filter.onlyAvailable,
            onChanged: (v) =>
                setState(() => _filter = _filter.copyWith(onlyAvailable: v)),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Hanya acara gratis'),
            value: _filter.onlyFree,
            onChanged: (v) =>
                setState(() => _filter = _filter.copyWith(onlyFree: v)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () =>
                      Navigator.pop(context, const EventFilter()),
                  child: const Text('Reset'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, _filter),
                  child: const Text('Terapkan'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
