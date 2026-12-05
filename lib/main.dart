import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'model/menu.dart';
import 'data_dummy.dart';
import 'ui/widget/kartu_menu.dart';
import 'ui/halaman/halaman_rinci_menu.dart';
import 'ui/halaman/halaman_tentang.dart';
import 'ui/halaman/halaman_utama.dart';
import 'jalur.dart';
import 'keranjang_state.dart';
import 'uji_jaringan.dart';

void main() {
  runApp(
    ChangeNotifierProvider<KeranjangState>(
      create: (_) => KeranjangState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Jalur.utama,
      routes: {
        Jalur.utama: (context) => const HalamanUtama(),
        Jalur.tentang: (context) => const HalamanTentang(),
      },
    );
  }
}

class HalamanMenu extends StatefulWidget {
  const HalamanMenu({super.key});

  @override
  State<HalamanMenu> createState() => _HalamanMenuState();
}

class _HalamanMenuState extends State<HalamanMenu> {
  late final TextEditingController _kataKunci;
  late final List<Menu> _semuaMenu;
  String _kategoriTerpilih = 'semua';
  bool _tampilGrid = false;

  final List<String> _daftarPesananMasuk = [];

  @override
  void initState() {
    super.initState();
    _kataKunci = TextEditingController();
    _semuaMenu = muatMenuBanyak();
    ujiJaringan();
  }

  @override
  void dispose() {
    _kataKunci.dispose();
    super.dispose();
  }

  List<Menu> get menuTersaring {
    final kunci = _kataKunci.text.toLowerCase().trim();
    List<Menu> hasil = _semuaMenu;

    if (kunci.isNotEmpty) {
      hasil = hasil
          .where(
            (menu) =>
                menu.nama.toLowerCase().contains(kunci) ||
                menu.kategori.toLowerCase().contains(kunci),
          )
          .toList();
    }

    if (_kategoriTerpilih != 'semua') {
      hasil = hasil
          .where(
            (menu) =>
                menu.kategori.toLowerCase() == _kategoriTerpilih.toLowerCase(),
          )
          .toList();
    }

    return hasil;
  }

  @override
  Widget build(BuildContext context) {
    final hasil = menuTersaring;
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Kantin (Pesanan: ${_daftarPesananMasuk.length})'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.of(context).pushNamed('/tentang');
            },
          ),
          IconButton(
            icon: Icon(_tampilGrid ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                _tampilGrid = !_tampilGrid;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _kataKunci,
              decoration: InputDecoration(
                hintText: 'Cari menu atau kategori',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _kataKunci.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _kataKunci.clear();
                          });
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
              ),
              onChanged: (teks) {
                setState(() {});
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: const Text('Semua'),
                  selected: _kategoriTerpilih == 'semua',
                  onSelected: (selected) {
                    setState(() {
                      _kategoriTerpilih = 'semua';
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Makanan'),
                  selected: _kategoriTerpilih == 'makanan',
                  onSelected: (selected) {
                    setState(() {
                      _kategoriTerpilih = 'makanan';
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Minuman'),
                  selected: _kategoriTerpilih == 'minuman',
                  onSelected: (selected) {
                    setState(() {
                      _kategoriTerpilih = 'minuman';
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: hasil.isEmpty
                ? const Center(child: Text('Menu tidak ditemukan'))
                : LayoutBuilder(
                    builder: (context, batasan) {
                      if (!_tampilGrid) {
                        return ListView.builder(
                          itemCount: hasil.length,
                          itemBuilder: (context, indeks) {
                            return KartuMenu(
                              menu: hasil[indeks],
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (context) {
                                      return HalamanRinciMenu(
                                        menu: hasil[indeks],
                                      );
                                    },
                                  ),
                                );
                              },
                            );
                          },
                        );
                      } else {
                        final jumlahKolom = batasan.maxWidth < 600 ? 2 : 3;
                        return GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: jumlahKolom,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 1.0,
                              ),
                          itemCount: hasil.length,
                          itemBuilder: (context, indeks) {
                            return KartuMenu(
                              menu: hasil[indeks],
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (context) {
                                      return HalamanRinciMenu(
                                        menu: hasil[indeks],
                                      );
                                    },
                                  ),
                                );
                              },
                            );
                          },
                        );
                      }
                    },
                  ),
          ),
        ],
      ),
    );
  }
}