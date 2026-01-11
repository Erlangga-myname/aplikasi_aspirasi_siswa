import 'package:flutter/material.dart';
import '../models/aspirasi.dart';
import '../utils/constants.dart';
import 'status_chip.dart';

class ComplaintCard extends StatelessWidget {
  final Aspirasi aspirasi;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showStudentName;

  const ComplaintCard({
    super.key,
    required this.aspirasi,
    this.onTap,
    this.trailing,
    this.showStudentName = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding, vertical: 5),
      child: ListTile(
        title: Text(aspirasi.judul),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showStudentName)
              Text("${AppConstants.from}: ${aspirasi.namaSiswa ?? 'Unknown'}"),
            Text("${AppConstants.category}: ${aspirasi.kategori}"),
            Row(
              children: [
                Text("${AppConstants.status}: "),
                StatusChip(status: aspirasi.status),
              ],
            ),
          ],
        ),
        trailing: trailing ?? Icon(
          aspirasi.status == AppConstants.statusSelesai
              ? Icons.check_circle
              : Icons.pending,
          color: aspirasi.status == AppConstants.statusSelesai
              ? AppConstants.successColor
              : AppConstants.warningColor,
        ),
        onTap: onTap,
      ),
    );
  }
}