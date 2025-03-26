import 'package:flutter/material.dart';
import 'package:letscook/recipes_data.dart'; 

// Soomin 

class RecipeInfo {
  final String name;
  final String image;
  final List<String> recipe;
  final List<String> grocery;
  bool favorite; // Must be mutable for Favorites tab! 

  RecipeInfo({
    required this.name,
    required this.image,
    required this.recipe,
    required this.grocery,
    this.favorite = false, 
  });
}

class RecipeModel extends ChangeNotifier {
  final Map<String, RecipeInfo> _recipes = {...recipesData}; // Mapped Recipes from Data File

  // Get number of recipes -> mainly used to buidl the list
  int numRecipes() => _recipes.length;

  // Get a recipe by index -> mainly used to build the list
  RecipeInfo? getRecipe(int idx) => _recipes.values.elementAt(idx);

  // Function to return the user's favorite recipe/s
  List<RecipeInfo> usersFavRecipes() {
    return _recipes.values.where((recipe) => recipe.favorite).toList();
  }

  // Get the recipe information 



  /// Toggle Favorite
  void toggleFavorite(String recipeName) {
    if (_recipes.containsKey(recipeName)) {
      // Change the boolean value for favorites
      _recipes[recipeName]!.favorite = !_recipes[recipeName]!.favorite;
      // Update the Favorites Tab accordingly
      notifyListeners();
    }
  }
}
