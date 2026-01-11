class Aspirasi {
  final int? id;
  final int userId;
  final String judul;
  final String deskripsi;
  final String kategori;
  final String tanggal;
  String status; // Ubah menjadi non-final agar bisa diupdate
  final String? namaSiswa;

  Aspirasi({
    this.id,
    required this.userId,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    required this.tanggal,
    this.status = 'menunggu',
    this.namaSiswa,
  });

  factory Aspirasi.fromJson(Map<String, dynamic> json) {
    return Aspirasi(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      userId: json['user_id'] is int ? json['user_id'] : int.parse(json['user_id'].toString()),
      judul: json['judul'],
      deskripsi: json['deskripsi'],
      kategori: json['kategori'],
      tanggal: json['tanggal'],
      status: json['status'],
      namaSiswa: json['nama_siswa'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'judul': judul,
      'deskripsi': deskripsi,
      'kategori': kategori,
      'tanggal': tanggal,
      'status': status,
    };
  }
}
