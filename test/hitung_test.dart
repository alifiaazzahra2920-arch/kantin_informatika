import 'package:flutter_test/flutter_test.dart';
import 'package:kantin_informatika/logika/hitung.dart';

void main() {
  const isi = [
    ItemPesanan('Nasi Goreng', 15000, 2),
    ItemPesanan('Es Teh', 4000, 1),
  ];

  group('hitungTotal', () {
    test('2 Nasi Goreng + 1 Es Teh tanpa ongkir = 34000', () {
      expect(hitungTotal(isi), 34000);
    });

    test('dengan ongkir 5000 = 39000', () {
      expect(hitungTotal(isi, ongkir: 5000), 39000);
    });

    test('keranjang kosong [] = 0', () {
      expect(hitungTotal([]), 0);
    });

    test('3 porsi Soto Ayam 13000 tanpa ongkir = 39000', () {
      expect(
        hitungTotal([const ItemPesanan('Soto Ayam', 13000, 3)]),
        39000,
      );
    });
  });
}
