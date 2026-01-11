import 'package:flutter/material.dart';
import '../models/aspirasi.dart';
import '../utils/constants.dart';
import '../widgets/status_chip.dart';

class DetailAspirasiScreen extends StatelessWidget {
  final Aspirasi aspirasi;

  const DetailAspirasiScreen({super.key, required this.aspirasi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.detail),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      aspirasi.judul,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    SizedBox(height: 16),
                    _buildInfoRow(AppConstants.category, aspirasi.kategori),
                    _buildInfoRow(AppConstants.date, aspirasi.tanggal),
                    _buildInfoRow(AppConstants.from, aspirasi.namaSiswa ?? 'Unknown'),
                    _buildStatusChip(aspirasi.status),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: Padding(
                padding: EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.description,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: 8),
                    Text(aspirasi.deskripsi),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            '$label ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            '${AppConstants.status} ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          StatusChip(status: status),
        ],
      ),
    );
  }
}