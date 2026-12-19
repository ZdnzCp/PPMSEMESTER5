import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/format.dart';

/// Panel detail menu. Layout menyesuaikan ruang yang diberikan induknya
/// (bottom sheet di HP, panel samping di tablet) lewat [LayoutBuilder].
class MenuDetail extends StatelessWidget {
  const MenuDetail({
    super.key,
    required this.item,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  final MenuItem? item;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  IconData _iconFor(String kategori) => switch (kategori) {
        'Makanan' => Icons.restaurant,
        'Minuman' => Icons.local_cafe,
        'Snack' => Icons.fastfood,
        'Dessert' => Icons.icecream,
        _ => Icons.fastfood,
      };

  @override
  Widget build(BuildContext context) {
    final menu = item;
    final theme = Theme.of(context);

    if (menu == null) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.touch_app_outlined,
                  size: 48, color: theme.colorScheme.outline),
              const SizedBox(height: 12),
              const Text(
                'Pilih menu untuk melihat detailnya',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 480;
        final boxSize =
            (constraints.maxWidth * (wide ? 0.25 : 0.4)).clamp(72.0, 160.0);

        final image = Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            _iconFor(menu.kategori),
            size: boxSize * 0.5,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        );

        final info = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(menu.nama, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [Chip(label: Text(menu.kategori))],
            ),
            const SizedBox(height: 8),
            Text(
              formatRupiah(menu.harga),
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    image,
                    const SizedBox(width: 16),
                    Expanded(child: info),
                  ],
                )
              else ...[
                image,
                const SizedBox(height: 16),
                info,
              ],
              const SizedBox(height: 16),
              Text(menu.deskripsi, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 24),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton.outlined(
                        tooltip: 'Kurangi',
                        onPressed: quantity > 0 ? onRemove : null,
                        icon: const Icon(Icons.remove),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text('$quantity',
                            style: theme.textTheme.titleLarge),
                      ),
                      IconButton.outlined(
                        tooltip: 'Tambah',
                        onPressed: onAdd,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  // Label boleh membungkus ke baris kedua (Flexible) agar
                  // tidak overflow di panel sempit dengan teks 200%.
                  FilledButton(
                    onPressed: onAdd,
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add_shopping_cart),
                        SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'Tambah ke pesanan',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
