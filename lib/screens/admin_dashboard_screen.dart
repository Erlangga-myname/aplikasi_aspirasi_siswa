import 'package:flutter/material.dart';
import '../models/aspirasi.dart';
import '../services/api_service.dart';
import '../utils/constants.dart';
import '../widgets/complaint_card.dart';
import '../widgets/status_chip.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  _AdminDashboardScreenState createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  List<Aspirasi> _aspirasiList = [];
  String? _filterStatus;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    setState(() {
      _aspirasiList = ApiService().getAspirasi(status: _filterStatus);
    });
  }

  void _updateStatus(int id, String currentStatus) {
    String? nextStatus;
    if (currentStatus == 'menunggu') {
      nextStatus = 'proses';
    } else if (currentStatus == 'proses') {
      nextStatus = 'selesai';
    }

    if (nextStatus != null) {
      TextEditingController fbController = TextEditingController();
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Update Status ke $nextStatus"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Berikan umpan balik / progres:"),
              TextField(controller: fbController, maxLines: 3),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Batal"),
            ),
            TextButton(
              onPressed: () {
                // Simulasi update status
                ApiService().updateStatusSync(id, nextStatus!);
                if (fbController.text.isNotEmpty) {
                  ApiService().postUmpanBalikSync(id, fbController.text);
                }
                Navigator.pop(context);
                _refreshData();
              },
              child: Text("Simpan"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.adminDashboard),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: _refreshData),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FilterChip(
                  label: Text(AppConstants.all),
                  selected: _filterStatus == null,
                  onSelected: (_) => setState(() {
                    _filterStatus = null;
                    _refreshData();
                  }),
                ),
                FilterChip(
                  label: Text(AppConstants.waiting),
                  selected: _filterStatus == AppConstants.statusMenunggu,
                  onSelected: (_) => setState(() {
                    _filterStatus = AppConstants.statusMenunggu;
                    _refreshData();
                  }),
                ),
                FilterChip(
                  label: Text(AppConstants.inProgress),
                  selected: _filterStatus == AppConstants.statusProses,
                  onSelected: (_) => setState(() {
                    _filterStatus = AppConstants.statusProses;
                    _refreshData();
                  }),
                ),
              ],
            ),
          ),
          Expanded(
            child: _aspirasiList.isEmpty
                ? Center(child: Text("Tidak ada data"))
                : ListView.builder(
                   itemCount: _aspirasiList.length,
                   itemBuilder: (context, index) {
                     var item = _aspirasiList[index];
                     return ComplaintCard(
                       aspirasi: item,
                       showStudentName: true,
                       trailing: ElevatedButton(
                         onPressed: item.status == AppConstants.statusSelesai
                             ? null
                             : () => _updateStatus(item.id!, item.status),
                         child: Text(
                           item.status == AppConstants.statusMenunggu
                               ? AppConstants.process
                               : (item.status == AppConstants.statusProses
                                   ? AppConstants.completed
                                   : AppConstants.done),
                         ),
                       ),
                     );
                   },
                 ),
          ),
        ],
      ),
    );
  }
}
