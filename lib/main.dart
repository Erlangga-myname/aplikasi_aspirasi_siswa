import 'package:flutter/material.dart';
import 'screens/list_aspirasi_siswa_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'utils/constants.dart';

void main() {
  runApp(SarprasApp());
}

class SarprasApp extends StatelessWidget {
  const SarprasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppConstants.primaryColor,
          secondary: AppConstants.secondaryColor,
        ),
      ),
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppConstants.loginTitle,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ListAspirasiSiswaScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(250, AppConstants.buttonHeight),
              ),
              child: Text(AppConstants.studentButton),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AdminDashboardScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(250, AppConstants.buttonHeight),
                backgroundColor: AppConstants.secondaryColor,
                foregroundColor: Colors.white,
              ),
              child: Text(AppConstants.adminButton),
            ),
          ],
        ),
      ),
    );
  }
}
