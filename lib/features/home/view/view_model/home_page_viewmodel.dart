import "package:flutter/material.dart";
import "package:recipe_finder_app/core/base/api_service.dart";
import "package:recipe_finder_app/core/base/result.dart";
import "package:recipe_finder_app/core/models/recipe_models.dart";
import "package:recipe_finder_app/data/repositories/recipe_repository.dart";

class HomePageViewmodel extends ChangeNotifier {
  final RecipeRepository recipeRepository = getIt<RecipeRepository>();
  final TextEditingController searchController = TextEditingController();

  List<RecipeModels> recipeModel = [];
  bool isLoading = false;
  String? errorMessage;
  HomePageViewmodel() {
    searchController.addListener(() => notifyListeners());
    init();
  }

  Future<void> init() async {
    await fetchRecipe();
  }

  Future<void> fetchRecipe({String query = ""}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    //Validating the search text field
    final result = query.trim().isEmpty
        ? await recipeRepository.getRandomRecipe()
        : await recipeRepository.getComplexSearch(query);

    switch (result) {
      case Ok<List<RecipeModels>>():
        recipeModel = result.value;
      case Error<List<RecipeModels>>():
        errorMessage = result.error.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> clearFilter() async {
    searchController.clear();
    await fetchRecipe();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
