import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wastra_karsa/data/repositories/cultural_event_repository.dart';
import 'package:wastra_karsa/data/repositories/ticket_repository.dart';
import 'package:wastra_karsa/domain/models/cultural_event.dart';
import 'package:wastra_karsa/ui/core/category_icon.dart';
import 'package:wastra_karsa/ui/core/error_view.dart';
import 'package:wastra_karsa/ui/core/event_card.dart';
import 'package:wastra_karsa/ui/core/format.dart';
import 'package:wastra_karsa/ui/core/loading_view.dart';
import 'package:wastra_karsa/ui/home/home_view_model.dart';

/// Beranda: tiket belum hadir + event hari ini / kategori pilihan.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel(
      context.read<CulturalEventRepository>(),
      context.read<TicketRepository>(),
    )..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WastraKarsa')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            return const LoadingView(message: 'Memuat beranda...');
          }
          final error = _viewModel.error;
          if (error != null) {
            return ErrorView(message: error, onRetry: _viewModel.load);
          }
          return _buildContent(context);
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final tickets = _viewModel.pendingTickets;
    final events = _viewModel.events;
    final category = _viewModel.selectedCategory;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        _SectionTitle(
          category == null
              ? 'Event hari ini'
              : 'Event dalam kategori ${category.label}',
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text('Pilih kategori untuk melihat event budaya.'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Hari ini'),
                selected: category == null,
                showCheckmark: false,
                onSelected: (_) => _viewModel.selectCategory(null),
              ),
              for (final c in EventCategory.values)
                ChoiceChip(
                  avatar: Icon(c.icon, size: 18),
                  label: Text(c.label),
                  selected: category == c,
                  showCheckmark: false,
                  onSelected: (_) => _viewModel.selectCategory(c),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (events.isEmpty)
          _EmptyNote(
            category == null
                ? 'Tidak ada event yang dijadwalkan hari ini.'
                : 'Belum ada event dalam kategori ini.',
          ),
        for (final e in events) EventCard(event: e),
        _SectionTitle('Tiket yang belum ditandai hadir (${tickets.length})'),
        if (tickets.isEmpty)
          const _EmptyNote('Semua tiket sudah ditandai hadir.'),
        for (final t in tickets)
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.confirmation_number_outlined),
              title: Text(t.eventTitle),
              subtitle: Text('${t.venue}\n${formatTanggalJam(t.eventDate)}'),
              isThreeLine: true,
            ),
          ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

class _EmptyNote extends StatelessWidget {
  const _EmptyNote(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(text),
    );
  }
}
