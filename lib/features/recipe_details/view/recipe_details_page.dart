import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:recipe_finder_app/features/recipe_details/view/view_model/recipe_details_viewmodel.dart";
import "package:recipe_finder_app/features/recipe_details/view/widgets/ingredient_widget.dart";
import "package:recipe_finder_app/features/recipe_details/view/widgets/instruction_widget.dart";
import "package:recipe_finder_app/features/recipe_details/view/widgets/nutrition_widget.dart";

class RecipeDetailsPage extends StatelessWidget {
  final int recipeId;
  const RecipeDetailsPage({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeDetailsViewmodel>().fetchRecpieById(recipeId);
    });
    return DefaultTabController(
      length: 3,
      child: Consumer<RecipeDetailsViewmodel>(
        builder: (context, details, child) {
          final recipe = details.recipe;
          if (details.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (recipe == null) {
            return const Scaffold(
              body: Center(child: Text("No recipe found.")),
            );
          }
          if (details.errorMessage != null) {
            return Scaffold(
              appBar: AppBar(),
              body: Column(
                children: [
                  const Icon(Icons.wifi_off, size: 48, color: Colors.grey),
                  const SizedBox(height: 12),
                  Text(details.errorMessage!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => details.fetchRecpieById(recipeId),
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }
          return Scaffold(
            body: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 280,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Image.network(
                      recipe.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.broken_image, size: 80),
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      Text(
                        recipe.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TabBar(
                        labelColor: Theme.of(context).colorScheme.primary,
                        tabs: const [
                          Tab(text: 'Ingredients'),
                          Tab(text: 'Instructions'),
                          Tab(text: 'Nutrition'),
                        ],
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        height: 400,
                        child: TabBarView(
                          children: [
                            IngredientList(recipe: recipe),
                            //INstruction
                            InstructionWidget(recipe: recipe),
                            //Nutrition
                            NutritionList(recipe: recipe),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
