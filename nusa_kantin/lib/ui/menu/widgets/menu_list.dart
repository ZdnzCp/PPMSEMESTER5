import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/format.dart';

/// Daftar menu untuk layar compact (HP).
class MenuList extends StatelessWidget {
  const MenuList({
    super.key,
    required this.items,
    required this.quantityOf,
    required this.onTap,
    required this.onAdd,
    this.header,
  });

  final List<MenuItem> items;
  final int Function(int id) quantityOf;
  final ValueChanged<MenuItem> onTap;
  final ValueChanged<MenuItem> onAdd;

  /// Widget di bagian atas daftar (chip kategori), ikut ter-scroll
  /// sehingga aman saat landscape atau teks diperbesar.
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final offset = header == null ? 0 : 1;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length + offset,
      itemBuilder: (context, index) {
        if (header != null && index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: header,
          );
        }

        final item = items[index - offset];
        final qty = quantityOf(item.id);

        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            onTap: () => onTap(item),
            title: Text(
              item.nama,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              '${item.kategori} • ${formatRupiah(item.harga)}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Badge(
              isLabelVisible: qty > 0,
              label: Text('$qty'),
              child: IconButton.filledTonal(
                tooltip: 'Tambah ke pesanan',
                onPressed: () => onAdd(item),
                icon: const Icon(Icons.add_shopping_cart),
              ),
            ),
          ),
        );
      },
    );
  }
}
