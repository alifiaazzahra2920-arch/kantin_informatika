import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/draft_pesanan.dart';
import 'galat_api.dart';
import '../konfigurasi.dart';
import '../model/menu.dart';
import '../model/pesanan.dart';

typedef JsonMap = Map<String, dynamic>;

class LayananApi {
  Future<http.Response> kirim(
    Future<http.Response> Function() aksi,
  ) async {
    try {
      return await aksi().timeout(const Duration(seconds: 10));
    } on SocketException {
      throw GagalJaringan('Tidak ada sambungan ke server');
    } on TimeoutException {
      throw GagalJaringan('Server tidak menjawab dalam 10 detik');
    } on http.ClientException {
      throw GagalJaringan('Sambungan terputus');
    }
  }

  Never lemparGalat(http.Response tanggapan) {
    JsonMap? tubuh;
    try {
      final decoded = jsonDecode(tanggapan.body);
      if (decoded is JsonMap) {
        tubuh = decoded;
      }
    } catch (_) {
      throw GagalServer(
        tanggapan.statusCode,
        'Tanggapan server tidak terbaca',
      );
    }

    final pesan = tubuh?['message'] as String? ?? 'Galat di server';

    switch (tanggapan.statusCode) {
      case 422:
        final mentah = tubuh?['errors'] as JsonMap? ?? const <String, dynamic>{};
        final kolom = mentah.map(
          (kunci, daftar) => MapEntry(
            kunci,
            (daftar as List<dynamic>).map((e) => e.toString()).toList(),
          ),
        );
        throw GagalValidasi(kolom);
      case 409:
        throw GagalKonflik(pesan);
      default:
        throw GagalServer(tanggapan.statusCode, pesan);
    }
  }

  Future<List<Menu>> ambilMenu() async {
    final tanggapan = await kirim(
      () => http.get(
        Uri.parse('$alamatServer/api/menu'),
        headers: {'Accept': 'application/json'},
      ),
    );

    if (tanggapan.statusCode != 200) {
      lemparGalat(tanggapan);
    }

    final tubuh = jsonDecode(tanggapan.body) as JsonMap;
    final data = tubuh['data'] as List<dynamic>;

    return data
        .map((e) => Menu.fromJson(e as JsonMap))
        .toList();
  }

  Future<Pesanan> kirimPesanan(
    DraftPesanan draft, {
    required String kunciIdempoten,
  }) async {
    final tanggapan = await kirim(
      () => http.post(
        Uri.parse('$alamatServer/api/pesanan'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'X-Kunci-Idempoten': kunciIdempoten,
        },
        body: jsonEncode(draft.toJson()),
      ),
    );

    if (tanggapan.statusCode == 200 || tanggapan.statusCode == 201) {
      final tubuh = jsonDecode(tanggapan.body) as JsonMap;
      return Pesanan.fromJson(tubuh['data'] as JsonMap);
    }

    lemparGalat(tanggapan);
  }
}