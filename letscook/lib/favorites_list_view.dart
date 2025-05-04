import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:letscook/recipes_model_api.dart';
import 'package:letscook/recipe_detail_view.dart';


// Simran
class FavoritesListView extends StatefulWidget {
  const FavoritesListView({super.key});

  @override
  State<FavoritesListView> createState() => _FavoritesListViewState();
}

class _FavoritesListViewState extends State<FavoritesListView> {
  @override
  Widget build(BuildContext context) {
    // Use the Change Notifier model
    final recipeModel = Provider.of<RecipeModel>(context);

    // We use the function from recipe_model to get the user's favorite recipe/s
    final favoriteRecipes = recipeModel.usersFavRecipes();

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
      separatorBuilder: (context, index) => const SizedBox(height: 3),
      itemCount: favoriteRecipes.length,
      itemBuilder: (context, index) {
        final recipe = favoriteRecipes[index];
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
              style: const TextStyle(fontWeight: FontWeight.bold)),
            // Icon used to favorite
            trailing: IconButton(
              icon: Icon(
                recipe.favorite ? Icons.favorite : Icons.favorite_border,
                color: recipe.favorite ? Colors.deepOrange: Colors.black45,
              ),
              onPressed: () {
                recipeModel.toggleFavorite(recipe.id);
                //setState( () { });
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
    );
  }
}