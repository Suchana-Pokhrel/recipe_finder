import "package:recipe_finder_app/core/base/result.dart";
import "package:recipe_finder_app/core/models/recipe_details_model.dart";
import "package:recipe_finder_app/core/models/recipe_models.dart";

abstract class RecipeRepository {
  Future<Result<List<RecipeModels>>> getComplexSearch(
    String query, {
    String? cuisines,
  });
  Future<Result<RecipeDetailsModel>> getRecipeInformation(int id);
  Future<Result<List<RecipeModels>>> getRandomRecipe();
  //impl of local is pending
}
