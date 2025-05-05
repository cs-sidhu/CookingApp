import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:letscook/achievement_view.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:letscook/main.dart';
import 'package:provider/provider.dart';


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
        // Set the ingredients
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
    // Container for recipes
    final Map<String, RecipeInfo> _recipeMap = {};
    // Container for favorite recipes 
    final Map<String, RecipeInfo> _favoriteRecipes = {};
    // Store ids of favorite recipes 
    Set<String> _favoriteIds = {};

    // Get all recipes
    List<RecipeInfo> get allRecipes => _recipeMap.values.toList();

    // Get user's favorite recipes
    List<RecipeInfo> usersFavRecipes() => _favoriteRecipes.values.toList();

    // achievement based on favorites 
    bool _fiveFavs = false;
    bool _fiveFavsNew = false;

    bool get fiveFavsUnlocked => _fiveFavs;
    bool get fiveFavsNew => _fiveFavsNew;

    void achievementViewed() async {
      _fiveFavsNew = false;
      await saveAchievementsSP();
      notifyListeners();
    }

    // Loading favorite recipes from shared preference
    Future<void> loadFavoritesSP() async {
        // Get id list from shared preference (or set)
        final userPrefs = await SharedPreferences.getInstance();
        final favoriteIds = userPrefs.getStringList('favorite_ids') ?? [];
        _favoriteIds = favoriteIds.toSet();

        // API call to fetch all recipes that are set as favorites
        for (var id in _favoriteIds) {
            await fetchFavorites(id);
        }

        notifyListeners();
    }


    // Fetch Favorite Recipes -> set in favorite Recipes list 
    Future<void> fetchFavorites (String id) async {
        var url = Uri.parse("https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id");
        var response = await http.get(url);

        if (response.statusCode == 200) {
            var data = json.decode(response.body);
            var meal = data["meals"]?[0];
            // Parse info -> store in favorite recipes 
            if (meal != null) {
                var recipe = RecipeInfo.fromJSON(meal);
                recipe.favorite = true;
                _favoriteRecipes[recipe.id] = recipe;
            }
        }
    }

    // Save the favorite recipes in preferences 
    Future<void> saveFavoritesSP() async {
        final userPrefs = await SharedPreferences.getInstance();
        final favoriteIDs = _favoriteRecipes.values.map((recipe) => recipe.id).toList();
        await userPrefs.setStringList('favorite_ids', favoriteIDs);
    }

    //save data on favorites (5 yet or not)
    Future<void> saveAchievementsSP() async {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('fiveFavs', _fiveFavs);
        await prefs.setBool('fiveFavsNew', _fiveFavsNew);
    }

    Future<void> loadAchievementsSP() async {
        final prefs = await SharedPreferences.getInstance();
        _fiveFavs = prefs.getBool('fiveFavs') ?? false;
        _fiveFavsNew = prefs.getBool('fiveFavsNew') ?? false;
    }

    // Toggle Favorite -> use the ID value of the recipe
    void toggleFavorite(String id) async {
        RecipeInfo? recipe;

        // Find info either from recipe list or favorite list
        if (_recipeMap.containsKey(id)) {
            recipe = _recipeMap[id];
        } else if (_favoriteRecipes.containsKey(id)) {
            recipe = _favoriteRecipes[id];
        }

        if (recipe != null) {
            recipe.favorite = !recipe.favorite;
            // Toggle and store or remove the favorites 
            if (recipe.favorite) {
                _favoriteRecipes[id]= recipe;
            } else {
                _favoriteRecipes.remove(id);
                // Also set false if random list exists to sinc correctly 
                if (_recipeMap.containsKey(id)) {
                    _recipeMap[id]!.favorite = false;
                }
            }

            final totalFavorites = _favoriteRecipes.length;
            // ACHIEVEMENTS RELATED 
            if(!_fiveFavs && totalFavorites >= 5){
                _fiveFavs = true;
                _fiveFavsNew = true;
                await saveAchievementsSP();


                final context = navigatorKey.currentContext;

                if(context != null){
                    showDialog(context: context, 
                    builder: (_) => AlertDialog(
                    title: const Text("New Achievement!"), 
                    content: const Text("You've liked five recipes! Check your achievements tab!"),
                    actions: [
                        TextButton(
                        onPressed: () async {
                            Navigator.of(context).pop();
                        },
                        child: const Text("Ok"),
                        ),  
                    ],));
                }
        
            }
            
            // Save the favorite Recipes ids locally 
            await saveFavoritesSP();
            notifyListeners();
        } 
    }

    // Api Call to fetch random recipes using API key (JSON)
    Future<void> fetchRandomRecipes (int num) async {
        // Fetch random in first load of app 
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
                    // Set the favorite boolean
                    if (_recipeMap.containsKey(recipe.id)) {
                        recipe.favorite = _recipeMap[recipe.id]!.favorite;
                    } else if (_favoriteRecipes.containsKey(recipe.id)) {
                        recipe.favorite = true; // if search happen to contain favorites
                    }
                    _recipeMap[recipe.id] = recipe;
                }
            }
        }
        notifyListeners();
    }


    // Use Search Bar + API call
    final List<RecipeInfo> _searchResults = [];
    List<RecipeInfo> get searchResults => _searchResults;

    // Search Bar (containing words will display recipes accordingly)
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
                    } else if (_favoriteRecipes.containsKey(recipe.id)) {
                        recipe.favorite = true; // if search happen to contain favorites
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
                            } else if (_favoriteRecipes.containsKey(recipe.id)) {
                                recipe.favorite = true;  // if search happen to contain favorites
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
        {'image': 'images/enchilada.jpg', 'name': 'Enchilada', 'description': 'A spicy and savory enchilada with delicious sauce.', 'rating': 0},
        {'image': 'images/pancakes.jpg', 'name': 'Fluffy Pancakes', 'description': 'Light and fluffy pancakes perfect for breakfast.', 'rating': 0},
    ];
    final List<Map<String, dynamic>> _usersCreations = [];
    List<Map<String, dynamic>> get myCreationsList => [..._myCreationsList, ..._usersCreations];

    void addANewCreation(Map<String, dynamic> newCreation) {
        _usersCreations.add(newCreation);
        if (newCreation['privacy'] == 'public') {
            _publicCreations.add(newCreation);
        }
        saveCreationsSP();
        notifyListeners();
    }

    final List<Map<String, dynamic>> _publicCreations = [];
    List<Map<String, dynamic>> get publicCreations => _publicCreations;

    void addPublicCreation(Map<String, dynamic> newCreation) {
        _publicCreations.add(newCreation);
        saveCreationsSP();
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
        // final index = _publicCreations.indexOf(creation);
        creation['rating'] = newRating;
        final index = _usersCreations.indexOf(creation);
        if (index != -1) {
            _usersCreations[index]['rating'] = newRating;
            saveCreationsSP();
            notifyListeners();
        }
    }

    Future<void> saveCreationsSP() async {
        final userPrefs = await SharedPreferences.getInstance();
        final recipesMade = _usersCreations.map((creation) {
            return {
                'image': creation['image'] is File ? (creation['image'] as File).path : creation['image'],
                'name': creation['name'],
                'description': creation['description'],
                if (creation.containsKey('privacy')) 'privacy': creation['privacy'],
                'rating': creation['rating'] ?? 0,
            };
        }).toList();
        await userPrefs.setString('my_creations', jsonEncode(recipesMade));
    }

    Future<void> loadCreationsSP() async {
        final userPrefs = await SharedPreferences.getInstance();
        final recipesMade = userPrefs.getString('my_creations');
        if (recipesMade == null) return;

        final List createdList = jsonDecode(recipesMade);
        _usersCreations.clear();
        _publicCreations.clear();

        for (var creation in createdList) {
            final creationInfo = {
                'image': (creation['image'] as String).startsWith('images/') ? creation['image'] : File(creation['image']),
                'name': creation['name'],
                'description': creation['description'],
                if (creation.containsKey('privacy')) 'privacy': creation['privacy'],
                'rating': (creation['rating'] as num)?.toInt() ?? 0,
            };

            _usersCreations.add(creationInfo);
            if (creation['privacy'] == 'public') {
                _publicCreations.add(creationInfo);
            }
        }

        notifyListeners();
    }
}
