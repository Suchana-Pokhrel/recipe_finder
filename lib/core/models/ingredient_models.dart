class IngredientModel {
  final int id;
  final String name;
  final double amount;
  final String unit;

  IngredientModel({
    required this.id,
    required this.name,
    required this.amount,
    required this.unit,
  });

  //json to dart--deserialization
  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      amount: (json['amount'] as num? ?? 0).toDouble(),
      unit: json['unit'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {"id": id, "name": name, "amount": amount};
}
