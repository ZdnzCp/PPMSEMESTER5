import '../../domain/models/menu_item.dart';

class MenuRepository {
  const MenuRepository();

  List<MenuItem> getMenuItems() => _items;

  static const List<MenuItem> _items = [
    MenuItem(
      id: 1,
      nama: 'Nasi Goreng Spesial',
      kategori: 'Makanan',
      harga: 15000,
      deskripsi:
          'Nasi goreng dengan telur, ayam suwir, dan acar. Cocok untuk makan siang di sela kuliah.',
    ),
    MenuItem(
      id: 2,
      nama: 'Mie Ayam Bakso',
      kategori: 'Makanan',
      harga: 13000,
      deskripsi:
          'Mie ayam dengan topping bakso sapi, sawi, dan pangsit goreng renyah.',
    ),
    MenuItem(
      id: 3,
      nama: 'Ayam Geprek',
      kategori: 'Makanan',
      harga: 16000,
      deskripsi:
          'Ayam goreng tepung digeprek dengan sambal bawang level pedas pilihan, disajikan dengan nasi.',
    ),
    MenuItem(
      id: 4,
      nama: 'Soto Ayam',
      kategori: 'Makanan',
      harga: 14000,
      deskripsi:
          'Soto ayam kuah kuning hangat dengan soun, telur rebus, dan koya.',
    ),
    MenuItem(
      id: 5,
      nama: 'Es Teh Manis',
      kategori: 'Minuman',
      harga: 4000,
      deskripsi: 'Teh seduh dingin dengan gula pas, menyegarkan di siang hari.',
    ),
    MenuItem(
      id: 6,
      nama: 'Kopi Susu Gula Aren',
      kategori: 'Minuman',
      harga: 12000,
      deskripsi:
          'Espresso, susu segar, dan gula aren. Teman setia begadang mengerjakan tugas.',
    ),
    MenuItem(
      id: 7,
      nama: 'Jus Alpukat',
      kategori: 'Minuman',
      harga: 10000,
      deskripsi: 'Alpukat segar diblender dengan susu cokelat.',
    ),
    MenuItem(
      id: 8,
      nama: 'Air Mineral',
      kategori: 'Minuman',
      harga: 3000,
      deskripsi: 'Air mineral botol 600 ml.',
    ),
    MenuItem(
      id: 9,
      nama: 'Pisang Goreng',
      kategori: 'Snack',
      harga: 6000,
      deskripsi: 'Pisang kepok goreng krispi, 3 potong per porsi.',
    ),
    MenuItem(
      id: 10,
      nama: 'Batagor',
      kategori: 'Snack',
      harga: 10000,
      deskripsi: 'Batagor ikan dengan bumbu kacang dan kecap.',
    ),
    MenuItem(
      id: 11,
      nama: 'Puding Cokelat',
      kategori: 'Dessert',
      harga: 7000,
      deskripsi: 'Puding cokelat lembut dengan vla vanila.',
    ),
    MenuItem(
      id: 12,
      nama: 'Es Buah',
      kategori: 'Dessert',
      harga: 9000,
      deskripsi: 'Potongan buah segar dengan sirup, susu, dan es serut.',
    ),
  ];
}
