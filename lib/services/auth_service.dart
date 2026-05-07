import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // Fungsi Register
  static Future<bool> register(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Cek apakah username sudah dipakai
    if (prefs.containsKey(username)) {
      return false; // Gagal, username sudah ada
    }
    
    // Simpan username sebagai key dan password sebagai value
    await prefs.setString(username, password);
    return true;
  }

  // Fungsi Login
  static Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Ambil password yang tersimpan berdasarkan username
    String? savedPassword = prefs.getString(username);
    
    if (savedPassword != null && savedPassword == password) {
      // Jika cocok, simpan status sesi login
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('currentUser', username);
      return true;
    }
    return false;
  }

  // Cek apakah user sedang login
  static Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  // Fungsi Logout (Menghapus sesi)
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('currentUser');
  }
}