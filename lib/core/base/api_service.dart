import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:get_it/get_it.dart";
import "package:dio/dio.dart";
import "package:pretty_dio_logger/pretty_dio_logger.dart";
import "package:recipe_finder_app/data/data_sources/remote/recipe_api_service.dart";
import "package:recipe_finder_app/data/repositories/recipe_repository.dart";
import "package:recipe_finder_app/data/repositories/recipe_repository_impl.dart";

///[getIt] for dependency injection--reduces [dio] instance in every call.
final getIt = GetIt.instance;

class ApiService {
  ///[dio] for complex network operation
  final Dio dio;

  ApiService._internal()
    : dio = Dio(
        BaseOptions(
          baseUrl: "https://api.spoonacular.com",
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters.addAll({
            "apiKey": dotenv.env["API_KEY"] ?? 'default_value',
          });
          handler.next(options);
        },
      ),
    );

    dio.interceptors.add(
      /// logger for error message in console.
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: true,
      ),
    );
  }

  static void init() {
    //one instance of ApiService
    final apiService = ApiService._internal();

    getIt.registerLazySingleton<ApiService>(() => apiService);

    //register recipeapiservice-----apiservice
    getIt.registerLazySingleton<RecipeApiService>(
      () => RecipeApiService(apiService.dio),
    );
    //lazy creates instance when needed
    getIt.registerLazySingleton<RecipeRepository>(
      () => RecipeRepositoryImpl(recipeApiService: getIt<RecipeApiService>()),
    );
  }
}
