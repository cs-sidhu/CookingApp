import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RecipeInfo {
    final String id; // identify the correct recipe
    final String name; 
    final String image;
    final List<String> recipe;
    final List<String> grocery;
    bool favorite; // Must be mutable for Favorites tab! 

    RecipeInfo({
        required this.id,
        required this.name,
        required this.image,
        required this.recipe,
        required this.grocery,
        this.favorite = false, 
    });

    // Parse the JSON information and set them to attributes
    factory RecipeInfo.fromJSON(Map<String, dynamic> json) {
        // Set the instructions 
        var recipe_strings = <String>[];
        var origin = json["strInstructions"];
        if (origin != null && origin is String) {
            recipe_strings = origin.split("\n").where((elem) => elem.trim().isNotEmpty).toList();
        }

        var grocery_strings = <String>[];
        for (var i = 1; i <=20; i++) { // api has 20 elms
            var ingredient = json["strIngredient$i"];
            var measure = json["strMeasure$i"];
            if (ingredient != null && ingredient.toString().trim() != '') {
                grocery_strings.add("${ingredient ?? ""} ${measure ?? ""}".trim());
            }
        }
        // Return the Recipe Info data 
        return RecipeInfo(
            id: json["idMeal"],
            name: json["strMeal"],
            image: json["strMealThumb"],
            recipe: recipe_strings,
            grocery: grocery_strings,  
        );
    }
}

class RecipeModel extends ChangeNotifier {
    List<RecipeInfo> _recipes = [];
    List<RecipeInfo> _favorites = [];
    
    // Get all the recipes from the API 
    List<RecipeInfo> get allRecipes => _recipes;
    List<RecipeInfo> get allFavorites => _favorites;

    // Get number of recipes -> mainly used to build the list in the recipes tab
    int numRecipes() => _recipes.length;

    // Get a recipe by index -> mainly used to build the list
    RecipeInfo? getRecipe(int idx) => _recipes[idx];

    // Function to return the user's favorite recipe/s
    List<RecipeInfo> usersFavRecipes() {
        return _favorites;
    }

    // Toggle Favorite -> use the ID value of the recipe 
    void toggleFavorite(String id) async {
        
        final recipe = _recipes.firstWhere((r) => r.id == id);

        recipe.favorite = !recipe.favorite;

        if (recipe.favorite) {
            _favorites.add(recipe);
        } else {
            _favorites.removeWhere((r) => r.id == id);
        }

        notifyListeners();
    }

    // Api Call to fetch random recipes using API key (JSON) 
    Future<void> fetchRandomRecipes (int num) async {
        _recipes = [];
        while (_recipes.length < num) {
            try {
                var url = Uri.parse("https://www.themealdb.com/api/json/v1/1/random.php");
                var result = await http.get(url);
                if (result.statusCode == 200) {
                    var data = json.decode(result.body);
                    if (data["meals"] != null) {
                        var random = RecipeInfo.fromJSON(data["meals"][0]);
                        if (!_recipes.any((recipe) => recipe.id == random.id)) {
                            if (_favorites.any((f) => f.id == random.id)) {
                                random.favorite = true;
                            }
                            _recipes.add(random);
                        }
                    }
                }
            } catch (error) {
                print("Error in loading random meal from db: \$error");
            }
        }

        notifyListeners();
    }

    Future<void> fetchAllRecipeNames() async {
        _recipes = [];
        try {
            var url = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=");
            var result = await http.get(url);
            if (result.statusCode == 200) {
                var data = json.decode(result.body);
                if (data["meals"] != null) {
                    for (var item in data["meals"]) {
                        var recipe = RecipeInfo.fromJSON(item);
                        if (_favorites.any((f) => f.id == recipe.id)) {
                            recipe.favorite = true;
                        }
                        _recipes.add(recipe);
                    }
                }
            }
        } catch (error) {
            print("Error loading all meals from db: \$error");
        }
        notifyListeners();
    }

    List<String> get recipeNameOnly =>
        _recipes.map((recipe) => recipe.name).toList();

}
