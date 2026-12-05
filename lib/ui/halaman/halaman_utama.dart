import 'package:flutter/material.dart';

import 'halaman_keranjang.dart';
import 'halaman_menu.dart';
import '../widget/lencana_keranjang.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _indeksTab = 0;

  static const List<Widget> _isiTab = [
    HalamanMenu(),
    HalamanKeranjang(),
    Center(child: Text('Halaman Akun', style: TextStyle(fontSize: 16))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kantin Informatika')),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Kantin Informatika',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Tentang'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.pushNamed(context, '/tentang');
              },
            ),
          ],
        ),
      ),
      body: IndexedStack(index: _indeksTab, children: _isiTab),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indeksTab,
        onDestinationSelected: (indeksBaru) {
          setState(() {
            _indeksTab = indeksBaru;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          NavigationDestination(icon: LencanaKeranjang(), label: 'Keranjang'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }
}
