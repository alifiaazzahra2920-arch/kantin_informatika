import 'model/menu.dart';

List<Menu> muatMenuDummy() {
  return [
    Menu(
      id: 1,
      nama: 'Nasi Goreng',
      harga: 15000,
      kategori: 'makanan',
      tersedia: true,
      catatan: 'Pedas sedang',
    ),
    Menu(
      id: 2,
      nama: 'Es Teh Manis',
      harga: 5000,
      kategori: 'minuman',
      tersedia: true,
      catatan: 'Manis pas',
    ),
    Menu(
      id: 3,
      nama: 'Mie Ayam',
      harga: 12000,
      kategori: 'makanan',
      tersedia: true,
      catatan: 'Tanpa bawang',
    ),
  ];
}

List<Menu> muatMenuBanyak() {
  final asli = muatMenuDummy();
  final hasil = <Menu>[];
  for (var putaran = 1; putaran <= 20; putaran++) {
    for (final menu in asli) {
      hasil.add(
        Menu(
          id: hasil.length + 1,
          nama: '${menu.nama} $putaran',
          harga: menu.harga,
          kategori: menu.kategori,
          tersedia: menu.tersedia,
          catatan: menu.catatan,
        ),
      );
    }
  }
  return hasil;
}
