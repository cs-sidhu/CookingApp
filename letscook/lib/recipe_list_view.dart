import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:letscook/recipe_detail_view.dart';
import 'package:letscook/recipes_model_api.dart';


// Soomin

class RecipeListView extends StatefulWidget { // Change to stateful using API call
  const RecipeListView({super.key});

  @override
  State<RecipeListView> createState() => _RecipeListViewState();
}

class _RecipeListViewState extends State<RecipeListView> {
  // Depends on the status (fail or success) of completion of Fetch 
  bool _isLoading = false;
  // Search Bar Controlling
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _selectedCategory = '';
  // Categories of foods
  final List<String> categories = [
    "Seafood", "Lamb", "Chicken", "Vegan", "Pasta", "Dessert", "Pork", "Beef", "Vegetarian"
  ];

  @override
  void initState() {
    super.initState();
    // Load favorite recipes using shared preference
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final recipeModel = Provider.of<RecipeModel>(context, listen: false);
      await recipeModel.loadFavoritesSP();
      await recipeModel.loadAchievementsSP();
       await _loadInitialRecipes();
    });
  }

  // Load the Initial Recipes (now that they have more options modified)
  Future<void> _loadInitialRecipes() async {
    setState(() => _isLoading = true);

    final model = Provider.of<RecipeModel>(context, listen: false);

    await model.fetchRandomRecipes(10);

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    // Use the Change Notifier model
    final recipeModel = Provider.of<RecipeModel>(context);
    // Check the user flow and depending on them work!
    final recipes = _query.isNotEmpty || _selectedCategory.isNotEmpty ? recipeModel.searchResults : recipeModel.allRecipes;

    return Column(
      children: [
        // SEARCH BAR
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              // Search Bar content
              hintText: "Search the recipe to cook today..",
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  // Clear all the values
                  setState(() {
                    _searchController.clear();
                    _query = '';
                    _selectedCategory = '';
                  });
                  // Load the initial recipes!
                  _loadInitialRecipes();
                },
              ),
              // Rounded (square looks ugly)
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
            // When user enters value
            onSubmitted: (value) async {
              // Find the recipe that contains the name!! (API does it for us nice)
              setState(() {
                _query = value;
                _selectedCategory = '';
                _isLoading = true;
              });
              await recipeModel.fetchBySearch(value);
              setState(() => _isLoading = false);
            },
          ),
        ),

        // Side Scroll View ---> probably should change to images after this milestone
        Padding(

          padding: const EdgeInsets.symmetric(horizontal: 12.0),

          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              // Use the list containing names of content -> later on change to images is what the goal is for final presentation
              children: categories.map((val) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child:
                  // Blocks of chips that can be choiced!!
                  ChoiceChip(

                    label: Text(val, style: TextStyle(fontWeight: FontWeight.bold)),
                    selected: _selectedCategory == val,
                    onSelected: (_) async {

                      setState(() {
                        _selectedCategory = val;
                        _query = '';
                        _searchController.clear();
                        _isLoading = true;
                      });

                      await recipeModel.fetchByCategory(val);
                      setState(() => _isLoading = false);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ),

        // Same old List view however now depenidng on the loading status is managed here!
        Expanded(
          child: _isLoading ? const Center(child: CircularProgressIndicator())
              : ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
            separatorBuilder: (context, index) => const SizedBox(height:3),
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              final recipe = recipes[index];
              return Card ( 
                shape : RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  // Image
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12), 
                    child: Image.network(
                    recipe.image, width: 100, height: 100, fit: BoxFit.cover),
                  ),
                  // Name of Recipe
                  title: Text(
                    recipe.name, 
                    style: const TextStyle(fontWeight: FontWeight.bold,)),
                  // Icon used to favorite
                  trailing: IconButton(
                    icon: Icon(
                      recipe.favorite ? Icons.favorite : Icons.favorite_border,
                      color: recipe.favorite ? Colors.deepOrange: Colors.black45,
                    ),
                    onPressed: () {
                      recipeModel.toggleFavorite(recipe.id);
                      setState(() {});
                    },
                  ),
                  onTap: () {

                    // Implement the interaction with detail view here
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecipeDetailsView(
                            name: recipe.name,
                            img: recipe.image,
                            instructions_list: recipe.recipe,
                            grocery_list: recipe.grocery
                        ),
                      ),
                    );

                  },
                )
            );
              
            },
          ),
        ),
      ],
    );
  }
}

