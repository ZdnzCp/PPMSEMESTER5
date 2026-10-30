import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/event_item.dart';
import '../models/registration_ticket.dart';
import '../widgets/event_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/venue_map_viewer.dart';
import 'event_registration_screen.dart';
import 'registered_tickets_screen.dart';

class HomeEventsScreen extends StatefulWidget {
  const HomeEventsScreen({super.key});

  @override
  State<HomeEventsScreen> createState() => _HomeEventsScreenState();
}

class _HomeEventsScreenState extends State<HomeEventsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 3,
    vsync: this,
  );
  final List<EventItem> _events = buildSampleEvents();
  final List<RegistrationTicket> _tickets = [];

  EventFilter _filter = const EventFilter();
  int _galleryView = 0; // 0 = poster, 1 = denah

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<EventItem> get _filteredEvents => _events.where((e) {
    if (_filter.category != null && e.category != _filter.category) {
      return false;
    }
    if (_filter.onlyAvailable && e.isFull) return false;
    if (_filter.onlyFree && !e.isFree) return false;
    return true;
  }).toList();

  bool _isRegistered(EventItem e) => _tickets.any((t) => t.event.id == e.id);

  void _snack(String message, {SnackBarAction? action}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          action: action,
          persist: false,
        ),
      );
  }

  Future<void> _openFilter() async {
    final result = await showFilterBottomSheet(context, _filter);
    if (result != null) setState(() => _filter = result);
  }

  Future<void> _openRegistration(EventItem event) async {
    if (_isRegistered(event)) {
      _snack('Kamu sudah terdaftar di acara ini.');
      return;
    }
    final ticket = await Navigator.of(context).push<RegistrationTicket>(
      MaterialPageRoute(builder: (_) => EventRegistrationScreen(event: event)),
    );
    if (ticket == null || !mounted) return;

    setState(() {
      _tickets.insert(0, ticket);
      event.registered++;
    });
    _tabController.animateTo(2);
    _snack(
      'Pendaftaran berhasil! Tiket ${ticket.code} sudah aktif.',
      action: SnackBarAction(label: 'OK', onPressed: () {}),
    );
  }

  void _cancelTicket(RegistrationTicket ticket) {
    final index = _tickets.indexWhere((t) => t.id == ticket.id);
    if (index < 0) return;
    setState(() {
      _tickets.removeAt(index);
      ticket.event.registered--;
    });
    _snack(
      'Tiket ${ticket.code} dibatalkan.',
      action: SnackBarAction(
        label: 'URUNGKAN',
        onPressed: () => setState(() {
          _tickets.insert(index.clamp(0, _tickets.length), ticket);
          ticket.event.registered++;
        }),
      ),
    );
  }

  void _showDetail(EventItem event) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        final registered = _isRegistered(event);
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoryBadge(category: event.category),
                  const SizedBox(height: 12),
                  Text(
                    event.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(event.description, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  _DetailLine(Icons.person_outline_rounded, event.speaker),
                  _DetailLine(Icons.calendar_month_outlined, event.dateLabel),
                  _DetailLine(Icons.schedule_rounded, event.time),
                  _DetailLine(Icons.place_outlined, event.venue),
                  _DetailLine(Icons.sell_outlined, formatRupiah(event.price)),
                  _DetailLine(
                    Icons.event_seat_outlined,
                    event.isFull
                        ? 'Kuota penuh'
                        : 'Sisa ${event.remaining} dari ${event.quota} kursi',
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      icon: const Icon(Icons.confirmation_number_outlined),
                      label: Text(
                        registered
                            ? 'Sudah Terdaftar'
                            : event.isFull
                            ? 'Kuota Penuh'
                            : 'Daftar Sekarang',
                      ),
                      onPressed: (registered || event.isFull)
                          ? null
                          : () {
                              Navigator.pop(sheetContext);
                              _openRegistration(event);
                            },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NusaEvent Hub'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            const Tab(icon: Icon(Icons.event_note_rounded), text: 'Seminar'),
            const Tab(
              icon: Icon(Icons.collections_rounded),
              text: 'Galeri & Denah',
            ),
            Tab(
              icon: Badge(
                isLabelVisible: _tickets.isNotEmpty,
                label: Text('${_tickets.length}'),
                child: const Icon(Icons.confirmation_number_rounded),
              ),
              text: 'Tiket',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildEventsTab(),
          _buildGalleryTab(),
          RegisteredTicketsScreen(tickets: _tickets, onCancel: _cancelTicket),
        ],
      ),
    );
  }

  // ---------------- Tab 1: Seminar & Workshop ----------------
  Widget _buildEventsTab() {
    final events = _filteredEvents;
    return Column(
      children: [
        SizedBox(
          height: 56,
          child: Row(
            children: [
              Expanded(
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _chip('Semua', null, _filter.category == null),
                    for (final c in EventCategory.values)
                      _chip(c.label, c, _filter.category == c),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Filter lainnya',
                onPressed: _openFilter,
                icon: Badge(
                  isLabelVisible: _filter.hasExtra,
                  smallSize: 8,
                  child: const Icon(Icons.tune_rounded),
                ),
              ),
              const SizedBox(width: 4),
            ],
          ),
        ),
        Expanded(
          child: events.isEmpty
              ? const _EmptyState(
                  icon: Icons.search_off_rounded,
                  message: 'Tidak ada acara yang cocok dengan filter.',
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final pad = _sidePadding(constraints.maxWidth, 720);
                    return ListView.builder(
                      padding: EdgeInsets.fromLTRB(pad, 4, pad, 24),
                      itemCount: events.length,
                      itemBuilder: (context, i) {
                        final e = events[i];
                        return EventCard(
                          event: e,
                          isRegistered: _isRegistered(e),
                          onTap: () => _showDetail(e),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _chip(String label, EventCategory? category, bool selected) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: category == null
            ? null
            : Icon(category.icon, size: 18, color: category.color),
        label: Text(label),
        selected: selected,
        onSelected: (_) =>
            setState(() => _filter = _filter.copyWith(category: category)),
      ),
    );
  }

  // ---------------- Tab 2: Galeri & Denah ----------------
  Widget _buildGalleryTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: SegmentedButton<int>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(
                value: 0,
                icon: Icon(Icons.photo_library_outlined),
                label: Text('Poster'),
              ),
              ButtonSegment(
                value: 1,
                icon: Icon(Icons.map_outlined),
                label: Text('Denah'),
              ),
            ],
            selected: {_galleryView},
            onSelectionChanged: (s) => setState(() => _galleryView = s.first),
          ),
        ),
        Expanded(
          child: _galleryView == 0
              ? _buildPosterGrid()
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final pad = _sidePadding(constraints.maxWidth, 900);
                    return Padding(
                      padding: EdgeInsets.fromLTRB(pad, 4, pad, 16),
                      child: const VenueMapViewer(),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildPosterGrid() {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.68,
      ),
      itemCount: _events.length,
      itemBuilder: (context, i) =>
          _PosterTile(event: _events[i], onTap: () => _showDetail(_events[i])),
    );
  }

  static double _sidePadding(double width, double maxContent) =>
      width > maxContent + 32 ? (width - maxContent) / 2 : 16;
}

class _PosterTile extends StatelessWidget {
  const _PosterTile({required this.event, required this.onTap});
  final EventItem event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final base = event.category.color;
    final dark = Color.lerp(base, Colors.black, 0.4)!;
    return Material(
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [base, dark],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.type.label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: FittedBox(
                      child: Icon(
                        event.category.icon,
                        size: 64,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ),
                ),
                Text(
                  event.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  formatTanggal(event.startDate, short: true),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine(this.icon, this.text);
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message});
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: scheme.outline),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
