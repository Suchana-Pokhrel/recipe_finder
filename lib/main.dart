import "package:flutter/material.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:provider/provider.dart";
import "package:recipe_finder_app/core/base/api_service.dart";
import "package:recipe_finder_app/features/home/home_page.dart";
import "package:recipe_finder_app/features/home/view/view_model/home_page_viewmodel.dart";
import "package:recipe_finder_app/features/recipe_details/view/recipe_details_page.dart";
import "package:recipe_finder_app/features/recipe_details/view/view_model/recipe_details_viewmodel.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //loading the env file.
  await dotenv.load(fileName: ".env");
  ApiService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      //handles dynamic routing and centralized navigation
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case "/":
            return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                //injecting dependency
                create: (_) => HomePageViewmodel()..init(),
                child: const HomePage(),
              ),
            );

          case "/details":
            final id = settings.arguments as int;
            return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                create: (_) => RecipeDetailsViewmodel(),
                child: RecipeDetailsPage(recipeId: id),
              ),
            );

          default:
            return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                create: (_) => HomePageViewmodel()..init(),
                child: const HomePage(),
              ),
            );
        }
      },
    );
  }
}
