import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:letscook/recipe_model.dart';
import 'package:letscook/recipe_detail_view.dart';

// Arsema 

class AchievementView extends StatelessWidget {
  
  const AchievementView({super.key});

  @override
  Widget build(BuildContext context) {
    // Use the Change Notifier model
    final recipeModel = Provider.of<RecipeModel>(context);

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      separatorBuilder: (context, index) => const Divider(thickness: 1),
      itemCount: recipeModel.numRecipes(),
      itemBuilder: (context, index) {
        final recipe = recipeModel.getRecipe(index);
        return ListTile(
          // Image
          leading: Image.asset(recipe!.image, width: 100, height: 120, fit: BoxFit.cover),
          // Name of Recipe
          title: Text(recipe.name),
          // Icon used to favorite 
          trailing: IconButton(
            icon: Icon(
              recipe.favorite ? Icons.favorite : Icons.favorite_border,
              color: recipe.favorite ? Colors.deepOrange: Colors.black45,
            ),
            onPressed: () {
              recipeModel.toggleFavorite(recipe.name);
            },
          ),
          onTap: () {

            // // Implement the interaction with detail view here 
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => RecipeDetailsView(
            //       name: recipe.name,
            //       img: recipe!.image, 
            //       instructions_list: recipe.recipe,
            //       grocery_list: recipe.grocery

            //     ),
            //   ),
            // );
      
          },
        );
      },
    );
  }
}

    /* If anyone wants to use this instead of ListView builder! Here is the example I used
    ListView.separated(
      itemCount: 25,
      separatorBuilder: (BuildContext context, int index) => const Divider(),
      itemBuilder: (BuildContext context, int index) {
        return ListTile(
          title: Text('item $index'),
    );
  },
    )*/