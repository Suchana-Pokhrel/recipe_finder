class NutritionModels {
  final String name;
  final double amount;
  final String unit;

  NutritionModels({
    required this.name,
    required this.amount,
    required this.unit,
  });

  factory NutritionModels.fromJson(Map<String, dynamic> json) {
    return NutritionModels(
      name: json['name'] as String? ?? '',
      amount: (json['amount'] as num? ?? 0).toDouble(),
      unit: json['unit'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "amount": amount,
    "unit": unit,
  };
}
