import 'package:flutter/material.dart';

import '../core/format.dart';
import '../core/window_size.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final lines = viewModel.orderLines;

        if (lines.isEmpty) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.receipt_long_outlined,
                      size: 56, color: Theme.of(context).colorScheme.outline),
                  const SizedBox(height: 12),
                  const Text(
                    'Belum ada pesanan.\nTambahkan menu dari halaman Menu.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        final list = ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: lines.length,
          itemBuilder: (context, index) => _OrderTile(
            line: lines[index],
            onAdd: () => viewModel.add(lines[index].item),
            onRemove: () => viewModel.remove(lines[index].item),
          ),
        );

        final summary = _OrderSummary(
          totalJumlah: viewModel.totalJumlah,
          totalHarga: viewModel.totalHarga,
          onClear: viewModel.clearOrder,
        );

        // Landscape atau layar lebar: daftar di kiri, ringkasan di kanan.
        final sideBySide =
            MediaQuery.orientationOf(context) == Orientation.landscape ||
                !WindowSize.of(context).isCompact;

        if (sideBySide) {
          return Row(
            children: [
              Expanded(child: list),
              const VerticalDivider(width: 1),
              SizedBox(
                width: 320,
                child: SingleChildScrollView(child: summary),
              ),
            ],
          );
        }

        // Portrait HP: daftar di atas, ringkasan di bawah.
        final maxSummaryHeight = MediaQuery.sizeOf(context).height * 0.45;
        return Column(
          children: [
            Expanded(child: list),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxSummaryHeight),
              child: SingleChildScrollView(child: summary),
            ),
          ],
        );
      },
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({
    required this.line,
    required this.onAdd,
    required this.onRemove,
  });

  final OrderLine line;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = line.item;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.nama, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              '${formatRupiah(item.harga)} × ${line.qty}',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            // Wrap agar tidak overflow saat teks 200% atau layar sempit.
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 4,
              children: [
                // FittedBox: kontrol jumlah mengecil otomatis jika ruang sempit
                // (landscape + teks 200%) sehingga tidak overflow.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton.outlined(
                        tooltip: 'Kurangi',
                        visualDensity: VisualDensity.compact,
                        onPressed: onRemove,
                        icon: const Icon(Icons.remove),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text('${line.qty}',
                            style: theme.textTheme.titleMedium),
                      ),
                      IconButton.outlined(
                        tooltip: 'Tambah',
                        visualDensity: VisualDensity.compact,
                        onPressed: onAdd,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
                Text(
                  formatRupiah(item.harga * line.qty),
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({
    required this.totalJumlah,
    required this.totalHarga,
    required this.onClear,
  });

  final int totalJumlah;
  final int totalHarga;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.all(16),
      color: theme.colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Ringkasan Pesanan', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            _SummaryRow(label: 'Jumlah item', value: '$totalJumlah'),
            const Divider(height: 24),
            _SummaryRow(
              label: 'Total',
              value: formatRupiah(totalHarga),
              emphasize: true,
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onClear,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.delete_outline),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Kosongkan pesanan',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final style = emphasize
        ? Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.bodyLarge;

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 12,
      children: [
        Text(label, style: style),
        Text(value, style: style),
      ],
    );
  }
}
