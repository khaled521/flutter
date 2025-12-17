
class Recipe {
  final String id;
  final String name;
  final String description;
  final String image;
  final List<String> ingredients;
  final List<String> steps;
  final String category;
  final double rating;
  final String cookingTime;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.ingredients,
    required this.steps,
    required this.category,
    required this.rating,
    required this.cookingTime,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      ingredients: List<String>.from(json['ingredients']),
      steps: List<String>.from(json['steps']),
      category: json['category'],
      rating: json['rating'].toDouble(),
      cookingTime: json['cookingTime'],
    );
  }
}