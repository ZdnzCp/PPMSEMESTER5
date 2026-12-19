import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  Widget _buildDetail() {
    final selected = viewModel.selectedItem;
    return MenuDetail(
      item: selected,
      quantity: selected == null ? 0 : viewModel.quantityOf(selected.id),
      onAdd: () {
        if (selected != null) viewModel.add(selected);
      },
      onRemove: () {
        if (selected != null) viewModel.remove(selected);
      },
    );
  }

  /// Di HP, detail menu ditampilkan sebagai bottom sheet.
  void _showDetailSheet(BuildContext context, MenuItem item) {
    viewModel.selectItem(item);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) => _buildDetail(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final windowSize = WindowSize.of(context);

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final chips = _CategoryChips(
          categories: viewModel.categories,
          selected: viewModel.selectedCategory,
          onSelected: viewModel.selectCategory,
        );

        // Compact (HP): daftar dengan ListView.builder.
        if (windowSize.isCompact) {
          return MenuList(
            header: chips,
            items: viewModel.filteredItems,
            quantityOf: viewModel.quantityOf,
            onTap: (item) => _showDetailSheet(context, item),
            onAdd: viewModel.add,
          );
        }

        // Medium / expanded (tablet): grid + panel detail di samping.
        final detailWidth = windowSize == WindowSize.expanded ? 380.0 : 300.0;

        return Row(
          children: [
            Expanded(
              child: MenuGrid(
                header: chips,
                items: viewModel.filteredItems,
                selectedId: viewModel.selectedItem?.id,
                onTap: viewModel.selectItem,
              ),
            ),
            const VerticalDivider(width: 1),
            SizedBox(width: detailWidth, child: _buildDetail()),
          ],
        );
      },
    );
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips({
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  final List<String> categories;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final category in categories)
          ChoiceChip(
            label: Text(category),
            selected: category == selected,
            onSelected: (_) => onSelected(category),
          ),
      ],
    );
  }
}
