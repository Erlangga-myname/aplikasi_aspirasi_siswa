import '../models/aspirasi.dart';

// Service untuk simulasi data aspirasi tanpa koneksi API
class ApiService {
  // Data dummy aspirasi
  static final List<Aspirasi> _dummyAspirasi = [
    Aspirasi(
      id: 1,
      userId: 1,
      judul: 'AC di kelas 10 rusak',
      deskripsi: 'AC tidak dingin sejak pagi',
      kategori: 'Fasilitas Kelas',
      tanggal: '2023-10-01',
      status: 'menunggu',
      namaSiswa: 'Ahmad Yusuf',
    ),
    Aspirasi(
      id: 2,
      userId: 1,
      judul: 'Kamar mandi kotor',
      deskripsi: 'Kamar mandi lantai 2 perlu dibersihkan',
      kategori: 'Kebersihan',
      tanggal: '2023-10-02',
      status: 'proses',
      namaSiswa: 'Ahmad Yusuf',
    ),
    Aspirasi(
      id: 3,
      userId: 2,
      judul: 'Bola basket bocor',
      deskripsi: 'Bola di lapangan olahraga bocor',
      kategori: 'Olahraga',
      tanggal: '2023-10-03',
      status: 'selesai',
      namaSiswa: 'Budi Santoso',
    ),
  ];

  // Mendapatkan list aspirasi dengan filter opsional
  List<Aspirasi> getAspirasi({String? status, String? kategori}) {
    return _dummyAspirasi.where((a) {
      bool matchStatus = status == null || a.status == status;
      bool matchKategori = kategori == null || a.kategori == kategori;
      return matchStatus && matchKategori;
    }).toList();
  }

  // Mendapatkan aspirasi berdasarkan user ID
  List<Aspirasi> getAspirasiByUser(int userId) {
    return _dummyAspirasi.where((a) => a.userId == userId).toList();
  }

  // Simulasi kirim aspirasi baru
  bool postAspirasiSync(Aspirasi aspirasi) {
    // Tambah ID baru
    int newId = _dummyAspirasi.isNotEmpty ? _dummyAspirasi.last.id! + 1 : 1;
    Aspirasi newAspirasi = Aspirasi(
      id: newId,
      userId: aspirasi.userId,
      judul: aspirasi.judul,
      deskripsi: aspirasi.deskripsi,
      kategori: aspirasi.kategori,
      tanggal: aspirasi.tanggal,
      status: aspirasi.status,
      namaSiswa: 'Siswa Dummy',
    );
    _dummyAspirasi.add(newAspirasi);
    return true;
  }

  // Simulasi update status aspirasi
  bool updateStatusSync(int id, String status) {
    Aspirasi? aspirasi = _dummyAspirasi.firstWhere((a) => a.id == id);
    aspirasi.status = status;
    return true;
  }

  // Simulasi kirim umpan balik
  bool postUmpanBalikSync(int aspirasiId, String isi) {
    // Dalam dummy, tidak ada penyimpanan umpan balik, tapi return true
    return true;
  }

  // Method async untuk kompatibilitas (jika diperlukan)
  Future<List<Aspirasi>> getAspirasiAsync({String? status, String? kategori}) async {
    await Future.delayed(Duration(milliseconds: 100));
    return getAspirasi(status: status, kategori: kategori);
  }

  Future<List<Aspirasi>> getAspirasiByUserAsync(int userId) async {
    await Future.delayed(Duration(milliseconds: 100));
    return getAspirasiByUser(userId);
  }

  Future<bool> postAspirasi(Aspirasi aspirasi) async {
    await Future.delayed(Duration(milliseconds: 100));
    return postAspirasiSync(aspirasi);
  }

  Future<bool> updateStatus(int id, String status) async {
    await Future.delayed(Duration(milliseconds: 100));
    return updateStatusSync(id, status);
  }

  Future<bool> postUmpanBalik(int aspirasiId, String isi) async {
    await Future.delayed(Duration(milliseconds: 100));
    return postUmpanBalikSync(aspirasiId, isi);
  }
}
