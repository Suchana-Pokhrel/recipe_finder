import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:recipe_finder_app/features/home/view/view_model/home_page_viewmodel.dart";
import "package:recipe_finder_app/features/home/view/widgets/app_bar_widget.dart";
import "package:recipe_finder_app/features/home/view/widgets/recipe_details_widget.dart";
import "package:recipe_finder_app/features/home/view/widgets/search_field_widget.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(),
      body: Consumer<HomePageViewmodel>(
        builder: (context, viewModel, child) {
          final controller = viewModel.searchController;
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SearchFieldWidget(
                  controller: controller,
                  onClear: () => viewModel.clearFilter(),
                  onSubmitted: (value) => viewModel.fetchRecipe(query: value),
                ),
                const SizedBox(height: 8),
                if (viewModel.errorMessage != null)
                  Column(
                    children: [
                      Text(
                        viewModel.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                      TextButton(
                        onPressed: () => viewModel.init(),
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                Expanded(
                  child: viewModel.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : viewModel.recipeModel.isEmpty
                      ? const Center(child: Text("No recipe found"))
                      : ListView.builder(
                          itemBuilder: (context, index) {
                            final recipe = viewModel.recipeModel[index];
                            return Card(
                              child: InkWell(
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  "/details",
                                  arguments: recipe.id,
                                ),
                                child: RecipeDetailsWidget(recipe: recipe),
                              ),
                            );
                          },
                          itemCount: viewModel.recipeModel.length,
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
