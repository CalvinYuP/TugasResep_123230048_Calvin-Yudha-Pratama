import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'services/auth_service.dart';
import 'database/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.initHive();
  bool isLoggedIn = await AuthService.checkLoginStatus();
  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Resep App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Menggunakan Orange Muda sebagai warna utama
        primarySwatch: Colors.orange,
        primaryColor: Colors.orange[300],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.orange[300],
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange[300],
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: isLoggedIn ? const HomePage() : const LoginPage(),
    );
  }
}