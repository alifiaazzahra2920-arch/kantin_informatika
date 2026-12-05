import 'package:flutter/material.dart';

import '../../model/menu.dart';

class KartuMenu extends StatelessWidget {
  const KartuMenu({super.key, required this.menu, this.onTap});

  final Menu menu;
  final VoidCallback?
  onTap; // Dibuat opsional (boleh kosong) pakai tanda tanya (?)

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Icon(
          menu.kategori == 'minuman' ? Icons.local_cafe : Icons.restaurant,
        ),
        title: Text(
          menu.nama,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('Kategori: ${menu.kategori}'),
        trailing: Text('Rp${menu.harga}'),
        onTap: onTap,
      ),
    );
  }
}

class KartuMenuPetak extends StatelessWidget {
  const KartuMenuPetak({super.key, required this.menu});

  final Menu menu;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              menu.kategori == 'minuman' ? Icons.local_cafe : Icons.restaurant,
              size: 28,
            ),
            Text(
              menu.nama,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            Text('Rp${menu.harga}'),
          ],
        ),
      ),
    );
  }
}
