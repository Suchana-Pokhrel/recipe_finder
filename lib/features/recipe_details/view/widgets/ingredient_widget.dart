import 'package:flutter/material.dart';
import 'package:recipe_finder_app/core/models/recipe_details_model.dart';

class IngredientList extends StatelessWidget {
  final RecipeDetailsModel recipe;
  const IngredientList({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      //Ingredients
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemCount: recipe.ingredients.length,
      itemBuilder: (context, index) {
        final ing = recipe.ingredients[index];
        return ListTile(
          leading: const Icon(Icons.circle, size: 8),
          title: Text(ing.name),
          trailing: Text(
            '${ing.amount} ${ing.unit}',
            style: const TextStyle(color: Colors.grey),
          ),
        );
      },
    );
  }
}
