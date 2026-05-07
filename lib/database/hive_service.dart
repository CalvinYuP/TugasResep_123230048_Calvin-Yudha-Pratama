import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String boxName = 'favorite_recipes';

  // Inisialisasi Hive
  static Future<void> initHive() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  static Box getBox() => Hive.box(boxName);

  // Tambah ke favorit
  static void addFavorite(Map<String, dynamic> recipe) {
    var box = getBox();
    box.put(recipe['idMeal'], recipe);
  }

  // Hapus dari favorit
  static void removeFavorite(String idMeal) {
    var box = getBox();
    box.delete(idMeal);
  }

  // Cek apakah resep ada di favorit
  static bool isFavorite(String idMeal) {
    var box = getBox();
    return box.containsKey(idMeal);
  }

  // Ambil semua daftar favorit
  static List<Map<String, dynamic>> getFavorites() {
    var box = getBox();
    return box.values.map((e) => Map<String, dynamic>.from(e)).toList();
  }
}