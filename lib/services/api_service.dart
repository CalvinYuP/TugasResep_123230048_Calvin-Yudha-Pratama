import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Mengambil daftar resep
  static Future<List<Recipe>> getRecipes() async {
    final response = await http.get(Uri.parse('$baseUrl/filter.php?c=Chicken'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List meals = data['meals'];
      return meals.map((json) => Recipe.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat daftar resep');
    }
  }

  // Mengambil detail resep berdasarkan ID
  static Future<Map<String, dynamic>> getRecipeDetail(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/lookup.php?i=$id'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['meals'][0]; // Mengembalikan Map dari detail resep
    } else {
      throw Exception('Gagal memuat detail resep');
    }
  }
}