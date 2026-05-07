import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../database/hive_service.dart';

class DetailPage extends StatefulWidget {
  final String idMeal;

  const DetailPage({super.key, required this.idMeal});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<Map<String, dynamic>> _detailFuture;
  bool _isFavorite = false;
  Map<String, dynamic>? _recipeData;

  @override
  void initState() {
    super.initState();
    _isFavorite = HiveService.isFavorite(widget.idMeal);
    _detailFuture = ApiService.getRecipeDetail(widget.idMeal);
  }

  void _toggleFavorite() {
    if (_recipeData == null) return;

    setState(() {
      if (_isFavorite) {
        HiveService.removeFavorite(widget.idMeal);
        _isFavorite = false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Dihapus dari Favorit')),
        );
      } else {
        // Simpan data esensial untuk ditampilkan di halaman favorit
        final favoriteData = {
          'idMeal': _recipeData!['idMeal'],
          'strMeal': _recipeData!['strMeal'],
          'strMealThumb': _recipeData!['strMealThumb'],
        };
        HiveService.addFavorite(favoriteData);
        _isFavorite = true;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ditambahkan ke Favorit')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Resep'),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          _recipeData = snapshot.data!;
          final recipe = _recipeData!;

          // Mengambil bahan-bahan (ingredients) dari API yang formatnya strIngredient1 - 20
          List<String> ingredients = [];
          for (int i = 1; i <= 20; i++) {
            final ingredient = recipe['strIngredient$i'];
            final measure = recipe['strMeasure$i'];
            if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
              ingredients.add('$measure $ingredient');
            }
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(recipe['strMealThumb'], height: 250, fit: BoxFit.cover),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipe['strMeal'],
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Chip(label: Text(recipe['strCategory'])),
                          const SizedBox(width: 8),
                          Chip(label: Text(recipe['strArea'])),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _toggleFavorite,
                          icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
                          label: Text(_isFavorite ? 'Hapus dari Favorit' : 'Tambah ke Favorit'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isFavorite ? Colors.red : Colors.orange,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text('Bahan-bahan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      ...ingredients.map((ing) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Text('• $ing', style: const TextStyle(fontSize: 16)),
                          )),
                      const SizedBox(height: 24),
                      const Text('Cara Memasak', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        recipe['strInstructions'],
                        style: const TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}