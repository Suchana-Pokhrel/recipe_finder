import "dart:io";
import "package:recipe_finder_app/core/base/result.dart";
import "package:recipe_finder_app/core/models/recipe_details_model.dart";
import "package:recipe_finder_app/core/models/recipe_models.dart";
import "package:recipe_finder_app/data/data_sources/remote/recipe_api_service.dart";
import "package:recipe_finder_app/data/repositories/recipe_repository.dart";

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeApiService recipeApiService;

  RecipeRepositoryImpl({required this.recipeApiService});

  @override
  Future<Result<List<RecipeModels>>> getComplexSearch(
    String query, {
    String? cuisines,
  }) async {
    try {
      final data = await recipeApiService.getComplexSearch(query);
      return Ok(data);
    } catch (e) {
      return const Error(HttpException("Something went wrong."));
    }
  }

  @override
  Future<Result<List<RecipeModels>>> getRandomRecipe() async {
    try {
      final data = await recipeApiService.getRandomRecipe();
      return Ok(data);
    } catch (e) {
      return Error(HttpException("Invalid Response: $e"));
    }
  }

  @override
  Future<Result<RecipeDetailsModel>> getRecipeInformation(int id) async {
    try {
      final data = await recipeApiService.getRecipeInformation(id);
      return Ok(data);
    } catch (e) {
      return Error(HttpException("Invalid Response: $e"));
    }
  }
}
