import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/recipe.dart';
import '../utils/constants.dart';

class RecipeService {
  Future<List<Recipe>> loadRecipes() async {
    final String response = await rootBundle.loadString(Constants.recipesJsonPath);
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Recipe.fromJson(json)).toList();
  }

  List<Recipe> searchRecipes(List<Recipe> recipes, String query) {
    return recipes.where((recipe) => recipe.name.toLowerCase().contains(query.toLowerCase())).toList();
  }

  List<Recipe> filterByCategory(List<Recipe> recipes, String category) {
    if (category == 'All') return recipes;
    return recipes.where((recipe) => recipe.category == category).toList();
  }
}