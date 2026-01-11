import 'package:flutter/material.dart';
import '../models/aspirasi.dart';
import '../services/api_service.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';

class FormAspirasiScreen extends StatefulWidget {
  const FormAspirasiScreen({super.key});

  @override
  _FormAspirasiScreenState createState() => _FormAspirasiScreenState();
}

class _FormAspirasiScreenState extends State<FormAspirasiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();
  String _kategori = 'Fasilitas Kelas';
  bool _isLoading = false;

  final List<String> _kategoriList = AppConstants.kategoriList;

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final localContext = context;

      // Membuat objek aspirasi baru
      Aspirasi aspirasi = Aspirasi(
        userId: 1, // Dummy User ID Siswa
        judul: _judulController.text,
        deskripsi: _deskripsiController.text,
        kategori: _kategori,
        tanggal: DateTime.now().toIso8601String().split('T')[0],
      );

      // Simulasi kirim aspirasi (akan ditambahkan ke dummy data)
      bool success = await ApiService().postAspirasi(aspirasi);

      setState(() => _isLoading = false);

      if (success) {
        ScaffoldMessenger.of(localContext).showSnackBar(
          SnackBar(content: Text(AppConstants.successMessage)),
        );
        Navigator.pop(localContext);
      } else {
        ScaffoldMessenger.of(localContext).showSnackBar(
          SnackBar(content: Text(AppConstants.errorMessage)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppConstants.submitComplaint)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _judulController,
                decoration: InputDecoration(labelText: AppConstants.titleLabel),
                validator: (v) =>
                    v!.isEmpty ? 'Judul tidak boleh kosong' : null,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField(
                initialValue: _kategori,
                decoration: InputDecoration(labelText: AppConstants.categoryLabel),
                items: _kategoriList
                    .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                    .toList(),
                onChanged: (v) => setState(() => _kategori = v.toString()),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _deskripsiController,
                decoration: InputDecoration(labelText: AppConstants.descriptionLabel),
                maxLines: 4,
                validator: (v) =>
                    v!.isEmpty ? 'Deskripsi tidak boleh kosong' : null,
              ),
              SizedBox(height: 24),
              CustomButton(
                text: AppConstants.submitButton,
                onPressed: _submit,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
