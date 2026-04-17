//display data in home page--random data

class RecipeModels {
  final int id;
  final String title;
  final String image;

  RecipeModels({required this.id, required this.title, required this.image});

  factory RecipeModels.fromJson(Map<String, dynamic> json) {
    return RecipeModels(
      id: json["id"] ?? 0,
      title: json["title"] ?? "Unknown Recipe",
      image: json["image"] ?? "",
    );
  }
}
