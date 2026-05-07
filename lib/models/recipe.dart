class Recipe {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;

  Recipe({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      idMeal: json['idMeal'],
      strMeal: json['strMeal'],
      strMealThumb: json['strMealThumb'],
    );
  }
}