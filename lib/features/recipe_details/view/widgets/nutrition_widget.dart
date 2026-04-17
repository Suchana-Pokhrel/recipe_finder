import 'package:flutter/material.dart';
import 'package:recipe_finder_app/core/models/recipe_details_model.dart';

class NutritionList extends StatelessWidget {
  final RecipeDetailsModel recipe;
  const NutritionList({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final nutrition = recipe.nutrition[index];

        return ListTile(
          title: Text(nutrition.name),
          trailing: Text('${nutrition.amount} ${nutrition.unit}'),
        );
      },
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemCount: recipe.nutrition.length,
    );
  }
}
