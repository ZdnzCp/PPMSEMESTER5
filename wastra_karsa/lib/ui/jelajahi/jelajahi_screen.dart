import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wastra_karsa/data/repositories/cultural_event_repository.dart';
import 'package:wastra_karsa/domain/models/cultural_event.dart';
import 'package:wastra_karsa/ui/core/category_icon.dart';
import 'package:wastra_karsa/ui/core/error_view.dart';
import 'package:wastra_karsa/ui/core/event_card.dart';
import 'package:wastra_karsa/ui/core/loading_view.dart';
import 'package:wastra_karsa/ui/jelajahi/jelajahi_view_model.dart';

/// Jelajahi: daftar event dengan SegmentedButton kategori.
class JelajahiScreen extends StatefulWidget {
  const JelajahiScreen({super.key});

  @override
  State<JelajahiScreen> createState() => _JelajahiScreenState();
}

class _JelajahiScreenState extends State<JelajahiScreen> {
  late final JelajahiViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = JelajahiViewModel(context.read<CulturalEventRepository>())
      ..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jelajahi event budaya')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            return const LoadingView(message: 'Memuat daftar event...');
          }
          final error = _viewModel.error;
          if (error != null) {
            return ErrorView(message: error, onRetry: _viewModel.load);
          }
          return _buildContent();
        },
      ),
    );
  }

  Widget _buildContent() {
    final events = _viewModel.events;
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Pilih kategori untuk melihat event budaya.'),
          ),
        ),
        // Dibungkus scroll horizontal agar 5 segmen muat di layar sempit.
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(16),
          child: SegmentedButton<EventCategory>(
            showSelectedIcon: false,
            segments: [
              for (final c in EventCategory.values)
                ButtonSegment(
                  value: c,
                  icon: Icon(c.icon),
                  label: Text(c.label),
                ),
            ],
            selected: {_viewModel.selectedCategory},
            onSelectionChanged: (s) => _viewModel.selectCategory(s.first),
          ),
        ),
        Expanded(
          child: events.isEmpty
              ? const Center(child: Text('Belum ada event dalam kategori ini.'))
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: events.length,
                  itemBuilder: (context, i) => EventCard(event: events[i]),
                ),
        ),
      ],
    );
  }
}
