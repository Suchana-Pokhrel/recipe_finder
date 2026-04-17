import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:recipe_finder_app/core/models/recipe_details_model.dart';

class InstructionWidget extends StatelessWidget {
  final RecipeDetailsModel recipe;
  const InstructionWidget({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Html(
        data: recipe.instructions,
        style: {
          "ol": Style(
            fontSize: FontSize(15),
            lineHeight: const LineHeight(1.7),
          ),
          "li": Style(
            fontSize: FontSize(15),
            lineHeight: const LineHeight(1.7),
          ),
        },
      ),
    );
  }
}
