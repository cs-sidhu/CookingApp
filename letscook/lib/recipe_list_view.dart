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
  bool loading = true;
  String? fail;

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  // Load the recipes that are needed to be rendered as a list
  Future<void> loadRecipes() async {
    try {
      await Provider.of<RecipeModel>(context, listen: false).fetchRandomRecipes(20);
      setState(() {
        loading = false;
      });
    } catch (error) {
      setState(() {
        fail = error.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use the Change Notifier model
    final recipeModel = Provider.of<RecipeModel>(context);

    if (loading) {
      // Show users that the recipes are loading 
      return const Center(child: CircularProgressIndicator()); 
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      separatorBuilder: (context, index) => const Divider(thickness: 1),
      itemCount: recipeModel.numRecipes(),
      itemBuilder: (context, index) {
        final recipe = recipeModel.getRecipe(index);
        return ListTile(
          // Image
          leading: Image.network(recipe!.image, width: 100, height: 100, fit: BoxFit.cover),
          // Name of Recipe
          title: Text(recipe.name),
          // Icon used to favorite 
          trailing: IconButton(
            icon: Icon(
              recipe.favorite ? Icons.favorite : Icons.favorite_border,
              color: recipe.favorite ? Colors.deepOrange: Colors.black45,
            ),
            onPressed: () {
              recipeModel.toggleFavorite(recipe.id);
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
        );
      },
    );
  }
}

