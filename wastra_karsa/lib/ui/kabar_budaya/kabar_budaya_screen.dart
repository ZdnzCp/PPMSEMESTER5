import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wastra_karsa/data/repositories/culture_news_repository.dart';
import 'package:wastra_karsa/ui/core/error_view.dart';
import 'package:wastra_karsa/ui/core/format.dart';
import 'package:wastra_karsa/ui/core/loading_view.dart';
import 'package:wastra_karsa/ui/kabar_budaya/kabar_budaya_view_model.dart';

/// Kabar Budaya: daftar berita budaya terbaru.
class KabarBudayaScreen extends StatefulWidget {
  const KabarBudayaScreen({super.key});

  @override
  State<KabarBudayaScreen> createState() => _KabarBudayaScreenState();
}

class _KabarBudayaScreenState extends State<KabarBudayaScreen> {
  late final KabarBudayaViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = KabarBudayaViewModel(context.read<CultureNewsRepository>())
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
      appBar: AppBar(title: const Text('Kabar Budaya')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            return const LoadingView(message: 'Memuat kabar budaya...');
          }
          final error = _viewModel.error;
          if (error != null) {
            return ErrorView(message: error, onRetry: _viewModel.load);
          }
          final news = _viewModel.news;
          if (news.isEmpty) {
            return const Center(
              child: Text('Belum ada berita budaya untuk ditampilkan.'),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: news.length,
            itemBuilder: (context, i) {
              final item = news[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ListTile(
                  leading: const Icon(Icons.newspaper),
                  title: Text(item.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.summary),
                      const SizedBox(height: 4),
                      Text(
                        '${item.source} · ${formatTanggal(item.publishedAt)}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
