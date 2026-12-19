import 'package:flutter/foundation.dart';

import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

typedef OrderLine = ({MenuItem item, int qty});

class MenuViewModel extends ChangeNotifier {
  MenuViewModel(MenuRepository repository)
      : _items = repository.getMenuItems();

  static const String semua = 'Semua';

  final List<MenuItem> _items;
  final Map<int, int> _cart = {};
  String _selectedCategory = semua;
  MenuItem? _selectedItem;

  // ---- Menu ----
  List<String> get categories =>
      [semua, ..._items.map((e) => e.kategori).toSet()];

  String get selectedCategory => _selectedCategory;

  List<MenuItem> get filteredItems => _selectedCategory == semua
      ? _items
      : _items.where((e) => e.kategori == _selectedCategory).toList();

  MenuItem? get selectedItem => _selectedItem;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void selectItem(MenuItem? item) {
    _selectedItem = item;
    notifyListeners();
  }

  // ---- Pesanan ----
  int quantityOf(int id) => _cart[id] ?? 0;

  void add(MenuItem item) {
    _cart[item.id] = quantityOf(item.id) + 1;
    notifyListeners();
  }

  void remove(MenuItem item) {
    final qty = quantityOf(item.id);
    if (qty <= 1) {
      _cart.remove(item.id);
    } else {
      _cart[item.id] = qty - 1;
    }
    notifyListeners();
  }

  void clearOrder() {
    _cart.clear();
    notifyListeners();
  }

  List<OrderLine> get orderLines => [
        for (final item in _items)
          if (quantityOf(item.id) > 0) (item: item, qty: quantityOf(item.id)),
      ];

  int get totalJumlah => _cart.values.fold(0, (a, b) => a + b);

  int get totalHarga =>
      orderLines.fold(0, (sum, line) => sum + line.item.harga * line.qty);
}
