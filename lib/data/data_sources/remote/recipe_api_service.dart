import "package:dio/dio.dart";
import "package:recipe_finder_app/core/error/failure.dart";
import "package:recipe_finder_app/core/models/recipe_details_model.dart";
import "package:recipe_finder_app/core/models/recipe_models.dart";

class RecipeApiService {
  final Dio _dio;

  RecipeApiService(this._dio);

  Future<RecipeDetailsModel> getRecipeInformation(int id) async {
    try {
      final response = await _dio.get(
        "/recipes/$id/information", //end points with parameter
        queryParameters: {"includeNutrition": true},
      );
      return RecipeDetailsModel.fromJson(
        response.data,
      ); //deserialization --- json-dart
    } on DioException catch (e) {
      throw Failure.fromDioError(e);
    } catch (e) {
      throw Failure(errorMessage: "Unexpected Error: $e");
    }
  }

  Future<List<RecipeModels>> getRandomRecipe() async {
    try {
      final resonse = await _dio.get(
        "/recipes/random",
        queryParameters: {"number": 10},
      );
      final List recipes = resonse.data["recipes"];
      return recipes.map((e) => RecipeModels.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Failure.fromDioError(e);
    } catch (e) {
      throw Failure(errorMessage: "Unexpected Error");
    }
  }

  Future<List<RecipeModels>> getComplexSearch(
    String query, {
    String? cuisines,
  }) async {
    try {
      final response = await _dio.get(
        "/recipes/complexSearch",
        queryParameters: {"query": query, "number": 10},
      );
      final result = response.data["results"] as List;

      return result.map((e) => RecipeModels.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Failure.fromDioError(e);
    } catch (e) {
      throw Failure(errorMessage: "Parsing Error: ${e.toString()}");
    }
  }
}
