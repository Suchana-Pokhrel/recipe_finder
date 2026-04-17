import 'package:recipe_finder_app/core/models/ingredient_models.dart';
import 'package:recipe_finder_app/core/models/nutrition_models.dart';

//for the single recipe data display
class RecipeDetailsModel {
  final int id;
  final String title;
  final String image;
  final List<IngredientModel> ingredients;
  final String instructions;
  final List<NutritionModels> nutrition;

  RecipeDetailsModel({
    required this.id,
    required this.title,
    required this.image,
    required this.ingredients,
    required this.instructions,
    required this.nutrition,
  });

  factory RecipeDetailsModel.fromJson(Map<String, dynamic> json) {
    return RecipeDetailsModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "Title not found",
      image: json["image"] ?? "",
      //nested json formatting--if available in the API convert them and store them in list other wise return empty list.
      ingredients: json["extendedIngredients"] != null
          ? (json["extendedIngredients"] as List)
                .map((i) => IngredientModel.fromJson(i))
                .toList()
          : [],
      instructions: json["instructions"] ?? "No instructions available.",
      nutrition: json["nutrition"]?["nutrients"] != null
          ? (json["nutrition"]["nutrients"] as List)
                .map((n) => NutritionModels.fromJson(n))
                .toList()
          : [],
    );
  }
}
