import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../widgets/rating_stars.dart';
import '../providers/favorites_provider.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailsScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: recipe.id,
              child: Image.network(recipe.image, height: 250, width: double.infinity, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RatingStars(rating: recipe.rating),
                      Text('${recipe.cookingTime}', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text('Ingredients:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ...recipe.ingredients.map((ingredient) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Text('• $ingredient'),
                      )),
                  SizedBox(height: 16),
                  Text('Steps:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ...recipe.steps.asMap().entries.map((entry) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Text('${entry.key + 1}. ${entry.value}'),
                      )),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      favoritesProvider.toggleFavorite(recipe);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(favoritesProvider.isFavorite(recipe) ? 'Added to favorites' : 'Removed from favorites')),
                      );
                    },
                    child: Text(favoritesProvider.isFavorite(recipe) ? 'Remove from Favorites' : 'Add to Favorites'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}