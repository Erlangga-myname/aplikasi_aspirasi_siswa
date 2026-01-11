import 'package:flutter/material.dart';

// App Constants
class AppConstants {
  // App Info
  static const String appName = 'Aplikasi Pengaduan Sarpras';
  static const String appVersion = '1.0.0';

  // Status
  static const String statusMenunggu = 'menunggu';
  static const String statusProses = 'proses';
  static const String statusSelesai = 'selesai';

  // Categories
  static const List<String> kategoriList = [
    'Fasilitas Kelas',
    'Kebersihan',
    'Olahraga',
    'Laboratorium',
    'Lainnya',
  ];

  // Default User
  static const int defaultUserId = 1;
  static const String defaultUserName = 'Siswa Dummy';

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 8.0;
  static const double buttonHeight = 50.0;

  // Colors
  static const Color primaryColor = Colors.blue;
  static const Color secondaryColor = Colors.orangeAccent;
  static const Color successColor = Colors.green;
  static const Color warningColor = Colors.orange;
  static const Color errorColor = Colors.red;

  // Strings
  static const String loginTitle = 'Aplikasi Pengaduan Sarpras';
  static const String studentButton = 'Masuk Sebagai Siswa';
  static const String adminButton = 'Masuk Sebagai Admin';
  static const String complaintHistory = 'Histori Pengaduan';
  static const String submitComplaint = 'Kirim Pengaduan';
  static const String adminDashboard = 'Admin Dashboard';
  static const String noComplaints = 'Belum ada pengaduan';
  static const String noData = 'Tidak ada data';
  static const String titleLabel = 'Judul Pengaduan';
  static const String categoryLabel = 'Kategori';
  static const String descriptionLabel = 'Deskripsi Kerusakan';
  static const String submitButton = 'KIRIM LAPORAN';
  static const String refresh = 'Refresh';
  static const String all = 'Semua';
  static const String waiting = 'Menunggu';
  static const String inProgress = 'Proses';
  static const String completed = 'Selesai';
  static const String process = 'Proses';
  static const String done = 'Done';
  static const String successMessage = 'Aspirasi berhasil dikirim!';
  static const String errorMessage = 'Gagal mengirim aspirasi.';
  static const String updateStatus = 'Update Status ke';
  static const String feedbackPrompt = 'Berikan umpan balik / progres:';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String confirm = 'Konfirmasi';
  static const String yes = 'Ya';
  static const String no = 'Tidak';
  static const String loading = 'Memuat...';
  static const String error = 'Error';
  static const String retry = 'Coba Lagi';
  static const String back = 'Kembali';
  static const String detail = 'Detail';
  static const String search = 'Cari...';
  static const String from = 'Dari:';
  static const String status = 'Status:';
  static const String date = 'Tanggal:';
  static const String category = 'Kategori:';
  static const String description = 'Deskripsi:';
  static const String feedback = 'Umpan Balik:';
}