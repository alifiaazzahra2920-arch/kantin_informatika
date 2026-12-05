class Pesanan {
  Pesanan({
    required this.id,
    required this.namaPembeli,
    required this.total,
    required this.status,
    this.catatan,
  });

  final int id;
  final String namaPembeli;
  final int total;
  final String status;
  final String? catatan;

  factory Pesanan.fromJson(Map<String, dynamic> json) {
    return Pesanan(
      id: (json['id'] as num?)?.toInt() ?? 0,
      namaPembeli: json['nama_pembeli'] as String? ?? '',
      total: (json['total'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      catatan: json['catatan'] as String?,
    );
  }
}