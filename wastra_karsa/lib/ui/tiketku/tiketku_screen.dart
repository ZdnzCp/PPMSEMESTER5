import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wastra_karsa/data/repositories/ticket_repository.dart';
import 'package:wastra_karsa/domain/models/ticket.dart';
import 'package:wastra_karsa/ui/core/error_view.dart';
import 'package:wastra_karsa/ui/core/format.dart';
import 'package:wastra_karsa/ui/core/loading_view.dart';
import 'package:wastra_karsa/ui/tiketku/tiketku_view_model.dart';

/// Halaman Tiketku: checklist tiket belum hadir dan sudah hadir.
class TiketkuScreen extends StatefulWidget {
  const TiketkuScreen({super.key});

  @override
  State<TiketkuScreen> createState() => _TiketkuScreenState();
}

class _TiketkuScreenState extends State<TiketkuScreen> {
  late final TiketkuViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = TiketkuViewModel(context.read<TicketRepository>())..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tiketku')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            return const LoadingView(message: 'Memuat tiket...');
          }
          final error = _viewModel.error;
          if (error != null) {
            return ErrorView(message: error, onRetry: _viewModel.load);
          }
          return _buildList();
        },
      ),
    );
  }

  Widget _buildList() {
    final belum = _viewModel.unattended;
    final sudah = _viewModel.attended;
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text('Centang tiket setelah kamu menghadiri event.'),
        ),
        _SectionHeader(title: 'Belum ditandai hadir', count: belum.length),
        if (belum.isEmpty)
          const _EmptyNote(
            'Tidak ada tiket yang menunggu untuk ditandai hadir.',
          ),
        for (final t in belum) _buildTile(t),
        _SectionHeader(title: 'Sudah ditandai hadir', count: sudah.length),
        if (sudah.isEmpty)
          const _EmptyNote(
            'Tiket yang sudah ditandai hadir akan muncul di sini.',
          ),
        for (final t in sudah) _buildTile(t),
      ],
    );
  }

  Widget _buildTile(Ticket ticket) {
    return Card(
      key: ValueKey(ticket.id),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: CheckboxListTile(
        value: ticket.isAttended,
        onChanged: (v) => _viewModel.setAttended(ticket, v ?? false),
        secondary: const Icon(Icons.confirmation_number_outlined),
        title: Text(
          ticket.eventTitle,
          style: ticket.isAttended
              ? const TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        subtitle: Text(
          '${ticket.venue}\n'
          '${formatTanggalJam(ticket.eventDate)} · ${ticket.ticketType}',
        ),
        isThreeLine: true,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        '$title ($count)',
        style: Theme.of(context).textTheme.titleMedium,
      ),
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
