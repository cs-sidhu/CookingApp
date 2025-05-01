import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:letscook/achievement_view.dart';
import 'dart:convert';

import 'package:letscook/main.dart';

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
        var recipeStrings = <String>[];
        var origin = json["strInstructions"];
        if (origin != null && origin is String) {
            recipeStrings = origin.split("\n").where((elem) => elem.trim().isNotEmpty).toList();
        }

        var groceryStrings = <String>[];
        for (var i = 1; i <=20; i++) { // api has 20 elms
            var ingredient = json["strIngredient$i"];
            var measure = json["strMeasure$i"];
            if (ingredient != null && ingredient.toString().trim() != '') {
                groceryStrings.add("${ingredient ?? ""} ${measure ?? ""}".trim());
            }
        }
        // Return the Recipe Info data 
        return RecipeInfo(
            id: json["idMeal"],
            name: json["strMeal"],
            image: json["strMealThumb"],
            recipe: recipeStrings,
            grocery: groceryStrings,
        );
    }
}

class RecipeModel extends ChangeNotifier {
    final Map<String, RecipeInfo> _recipeMap = {};

    // Get all recipes
    List<RecipeInfo> get allRecipes => _recipeMap.values.toList();

    // Get user's favorite recipes
    List<RecipeInfo> usersFavRecipes() => _recipeMap.values.where((r) => r.favorite).toList();

    // achievement based on favorites 
    
    bool _fiveFavs = false;
    bool _fiveFavsNew = false;

    bool get fiveFavsUnlocked => _fiveFavs;
    bool get fiveFavsNew => _fiveFavsNew;

    void achievementViewed(){
      _fiveFavsNew = false;
      notifyListeners();
    }


    // Toggle Favorite -> use the ID value of the recipe
    void toggleFavorite(String id) {
        if (_recipeMap.containsKey(id)) {
            final recipe = _recipeMap[id]!;

            recipe.favorite = !recipe.favorite;
            final totalFavorites = usersFavRecipes().length;

            if(totalFavorites >= 5 && !_fiveFavs){
              _fiveFavs = true;
              _fiveFavsNew = true;

              final context = navigatorKey.currentContext;


              if(context != null){
                showDialog(context: context, 
                builder: (_) => AlertDialog(
                  title: const Text("New Achievement!"), 
                  content: const Text("You've liked five recipes! Check your achievements tab!"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                       child: const Text("Ok"),
                    ),  
                    

                  ],));
              }

              if(totalFavorites < 5 && _fiveFavs) {
                _fiveFavs = false;
                _fiveFavsNew = false;
              }
            }

            notifyListeners();
        }
    }

    // Api Call to fetch random recipes using API key (JSON)
    Future<void> fetchRandomRecipes (int num) async {
        int tries = 0;
        while (_recipeMap.length < num && tries < num * 2) {
            tries++;
            var url = Uri.parse("https://www.themealdb.com/api/json/v1/1/random.php");
            var result = await http.get(url);
            if (result.statusCode == 200) {
                var data = json.decode(result.body);
                final meal = data["meals"]?[0];
                if (meal != null) {
                    var recipe = RecipeInfo.fromJSON(meal);

                    if (!_recipeMap.containsKey(recipe.id)) {
                        _recipeMap[recipe.id] = recipe;

                    }
                }
            }
        }
        notifyListeners();
    }


    // Use Search Bar + API call
    final List<RecipeInfo> _searchResults = [];
    List<RecipeInfo> get searchResults => _searchResults;

    Future<void> fetchBySearch(String query) async {
        var url = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=$query");
        var response = await http.get(url);

        if (response.statusCode == 200) {
            var data = json.decode(response.body);

            var meals = data["meals"];

            _searchResults.clear();

            if (meals != null) {
                for (var json in meals) {
                    var recipe = RecipeInfo.fromJSON(json);

                    if (_recipeMap.containsKey(recipe.id)) {
                        recipe.favorite = _recipeMap[recipe.id]!.favorite;
                    }

                    _recipeMap[recipe.id] = recipe;

                    _searchResults.add(recipe);
                }
            }

            notifyListeners();
        }
    }

    // Filter By Category of Recipe + API
    Future<void> fetchByCategory(String category) async {
        _searchResults.clear();

        var url = Uri.parse("https://www.themealdb.com/api/json/v1/1/filter.php?c=$category");
        var response = await http.get(url);

        if (response.statusCode == 200) {
            var data = json.decode(response.body);

            var meals = data["meals"];

            if (meals != null) {
                for (final meal in meals) {
                    var mealId = meal["idMeal"];
                    var detailUrl = Uri.parse("https://www.themealdb.com/api/json/v1/1/lookup.php?i=$mealId");
                    var detailRes = await http.get(detailUrl);

                    if (detailRes.statusCode == 200) {

                        var detailData = json.decode(detailRes.body);

                        var full = detailData["meals"]?[0];
                        if (full != null) {

                            var recipe = RecipeInfo.fromJSON(full);
                            if (_recipeMap.containsKey(recipe.id)) {

                                recipe.favorite = _recipeMap[recipe.id]!.favorite;
                            }

                            _recipeMap[recipe.id] = recipe;

                            _searchResults.add(recipe);
                        }
                    }
                }
            }
            notifyListeners();
        }
    }

    final List<Map<String, dynamic>> _myCreationsList = [
        {'image': 'images/enchilada.jpg', 'name': 'Enchilada', 'description': 'A spicy and savory enchilada with delicious sauce.'},
        {'image': 'images/pancakes.jpg', 'name': 'Fluffy Pancakes', 'description': 'Light and fluffy pancakes perfect for breakfast.'},
    ];

    List<Map<String, dynamic>> get myCreationsList => _myCreationsList;

    void addANewCreation(Map<String, dynamic> newCreation) {
        _myCreationsList.add(newCreation);
        notifyListeners();
    }

    final List<Map<String, dynamic>> _publicCreations = [];
    List<Map<String, dynamic>> get publicCreations => _publicCreations;

    void addPublicCreation(Map<String, dynamic> newCreation) {
        _publicCreations.add(newCreation);
        notifyListeners();
    }

    bool badgeUnlocked = false;

    void markAsTried(Map<String, dynamic> newCreation) {
        if (!badgeUnlocked) {
            badgeUnlocked = true;
            debugPrint("Achievement Unlocked: A friend tried your recipe!");
            notifyListeners();
        }
    }

    void updatePublicRating(Map<String, dynamic> creation, int newRating) {
        final index = _publicCreations.indexOf(creation);
        if (index != -1) {
            _publicCreations[index]['rating'] = newRating;
            notifyListeners();
        }
    }
}
