import 'package:flutter/material.dart';

class FormPesanan extends StatefulWidget {
  final Function(String nama, int porsi) onPesananBerhasil;

  const FormPesanan({super.key, required this.onPesananBerhasil});

  @override
  State<FormPesanan> createState() => _FormPesananState();
}

class _FormPesananState extends State<FormPesanan> {
  final _kunciForm = GlobalKey<FormState>();
  String _namaPemesan = '';
  int _jumlahPorsi = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Pesanan Menu')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _kunciForm,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nama Pemesan',
                  border: OutlineInputBorder(),
                ),
                validator: (nilai) {
                  if (nilai == null || nilai.trim().isEmpty) {
                    return 'Nama pemesan wajib diisi';
                  }
                  return null;
                },
                onSaved: (nilai) {
                  _namaPemesan = nilai!.trim();
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Jumlah Porsi',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (nilai) {
                  if (nilai == null || nilai.trim().isEmpty) {
                    return 'Jumlah porsi wajib diisi';
                  }
                  final angka = int.tryParse(nilai.trim());
                  if (angka == null) {
                    return 'Isi dengan angka saja';
                  }
                  if (angka < 1 || angka > 10) {
                    return 'Pesanan 1 sampai 10 porsi';
                  }
                  return null;
                },
                onSaved: (nilai) {
                  _jumlahPorsi = int.parse(nilai!.trim());
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_kunciForm.currentState!.validate()) {
                    _kunciForm.currentState!.save();
                    // Mengirim data kembali ke halaman utama
                    widget.onPesananBerhasil(_namaPemesan, _jumlahPorsi);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Pesan Sekarang'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}