import "package:flutter/material.dart";
import "package:recipe_finder_app/core/base/api_service.dart";
import "package:recipe_finder_app/core/base/result.dart";
import "package:recipe_finder_app/core/models/recipe_details_model.dart";
import "package:recipe_finder_app/data/repositories/recipe_repository.dart";

class RecipeDetailsViewmodel extends ChangeNotifier {
  final RecipeRepository recipeRepository = getIt<RecipeRepository>();
  RecipeDetailsModel? recipe;
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchRecpieById(int id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    final result = await recipeRepository.getRecipeInformation(id);
    switch (result) {
      case Ok<RecipeDetailsModel>():
        recipe = result.value;
      case Error<RecipeDetailsModel>():
        errorMessage = result.error.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
