import 'package:flutter/material.dart';

import 'halaman_rinci_menu.dart';
import '../widget/kartu_menu.dart';
import '../../keadaan_menu.dart';
import '../../service/layanan_api.dart';
import '../../model/menu.dart';

class HalamanMenu extends StatefulWidget {
  const HalamanMenu({super.key});

  @override
  State<HalamanMenu> createState() => _HalamanMenuState();
}

class _HalamanMenuState extends State<HalamanMenu> {
  List<Menu> _daftar = const [];
  KeadaanMuat _keadaan = KeadaanMuat.awal;
  String? _pesanGalat;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  void _tandaiGagal(String pesan) {
    if (!mounted) return;
    setState(() {
      _pesanGalat = pesan;
      _keadaan = KeadaanMuat.gagal;
    });
  }

  Future<void> _muat() async {
    setState(() {
      _keadaan = KeadaanMuat.memuat;
      _pesanGalat = null;
    });

    try {
      final hasil = await LayananApi().ambilMenu();
      if (!mounted) return;
      setState(() {
        _daftar = hasil;
        _keadaan = KeadaanMuat.berhasil;
      });
    } catch (e) {
      _tandaiGagal('Gagal memuat menu: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget isi;

    if (_keadaan == KeadaanMuat.awal || _keadaan == KeadaanMuat.memuat) {
      isi = const Center(child: CircularProgressIndicator());
    } else if (_keadaan == KeadaanMuat.gagal) {
      isi = Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _pesanGalat ?? 'Terjadi galat',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _muat,
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
      );
    } else if (_daftar.isEmpty) {
      isi = const Center(child: Text('Belum ada menu tersedia.'));
    } else {
      isi = ListView.builder(
        itemCount: _daftar.length,
        itemBuilder: (context, indeks) {
          final menu = _daftar[indeks];
          return KartuMenu(
            menu: menu,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) {
                    return HalamanRinciMenu(menu: menu);
                  },
                ),
              );
            },
          );
        },
      );
    }

    return Scaffold(body: isi);
  }
}