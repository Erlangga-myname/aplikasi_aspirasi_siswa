import 'package:flutter/material.dart';
import '../models/aspirasi.dart';
import '../services/api_service.dart';
import 'form_aspirasi_screen.dart';
import 'detail_aspirasi_screen.dart';
import '../utils/constants.dart';
import '../widgets/complaint_card.dart';

class ListAspirasiSiswaScreen extends StatefulWidget {
  const ListAspirasiSiswaScreen({super.key});

  @override
  _ListAspirasiSiswaScreenState createState() =>
      _ListAspirasiSiswaScreenState();
}

class _ListAspirasiSiswaScreenState extends State<ListAspirasiSiswaScreen> {
  List<Aspirasi> _aspirasiList = [];
  final int _dummyUserId = 1;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    setState(() {
      _aspirasiList = ApiService().getAspirasiByUser(_dummyUserId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.complaintHistory),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: _refreshData),
        ],
      ),
      body: _aspirasiList.isEmpty
          ? Center(child: Text(AppConstants.noComplaints))
          : ListView.builder(
              itemCount: _aspirasiList.length,
              itemBuilder: (context, index) {
                var item = _aspirasiList[index];
                return ComplaintCard(
                  aspirasi: item,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailAspirasiScreen(aspirasi: item),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FormAspirasiScreen()),
          );
          _refreshData();
        },
      ),
    );
  }
}
