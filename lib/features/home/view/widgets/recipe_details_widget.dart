import 'package:flutter/material.dart';
import 'package:recipe_finder_app/core/models/recipe_models.dart';

class RecipeDetailsWidget extends StatelessWidget {
  const RecipeDetailsWidget({super.key, required this.recipe});

  final RecipeModels recipe;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.network(
          recipe.image,
          width: 110,
          height: 110,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            width: 110,
            height: 110,
            color: Colors.grey,
            child: const Icon(Icons.broken_image),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  recipe.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
