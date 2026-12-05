import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../keranjang_state.dart';
import '../../../../model/menu.dart';
import 'form_pesanan.dart';

class HalamanRinciMenu extends StatefulWidget {
  const HalamanRinciMenu({super.key, required this.menu});
  final Menu menu;

  @override
  State<HalamanRinciMenu> createState() => _HalamanRinciMenuState();
}

class _HalamanRinciMenuState extends State<HalamanRinciMenu> {
  bool _sedangMembukaForm = false;

  Future<void> _bukaForm() async {
    if (_sedangMembukaForm) return;
    setState(() => _sedangMembukaForm = true);
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (context) => FormPesanan(
            onPesananBerhasil: (nama, porsi) {
              if (!mounted) return;
              final pesanGalat = context.read<KeranjangState>().tambah(
                widget.menu,
                jumlah: porsi,
              );
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    pesanGalat ??
                        '$porsi porsi ditambahkan ke keranjang (atas nama $nama).',
                  ),
                ),
              );
            },
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _sedangMembukaForm = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final menu = widget.menu;
    return Scaffold(
      appBar: AppBar(title: Text(menu.nama)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Kategori: ${menu.kategori}'),
          Text('Harga: Rp${menu.harga}'),
          Text(menu.catatan ?? 'Tanpa catatan'),
          Text(menu.tersedia ? 'Tersedia' : 'Sedang habis'),
          const SizedBox(height: 16),
          Consumer<KeranjangState>(
            builder: (context, keranjang, child) {
              final jumlah = keranjang.jumlahUntuk(menu.id);
              return Text('Di keranjang: $jumlah porsi');
            },
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: menu.tersedia && !_sedangMembukaForm ? _bukaForm : null,
            child: const Text('Tambah melalui form'),
          ),
        ],
      ),
    );
  }
}