class FoodItem {
  final String id;
  final String name;
  final String scientificName;
  final String category;
  final String season;
  final String color;
  final String country;
  final String availability;
  final String image;
  final String description;
  final double calories;
  final double protein;
  final double carbohydrates;
  final double fat;
  final double fiber;
  final double sugar;
  final double waterContent;
  final String glycemicIndex;
  final Map<String, dynamic> vitamins;
  final Map<String, dynamic> minerals;
  final List<String> healthBenefits;
  final List<String> storageTips;
  final List<String> preparationTips;
  final List<String> recipes;
  final List<String> nutrientGap;
  final List<String> cautions;

  FoodItem({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.category,
    required this.season,
    required this.color,
    required this.country,
    required this.availability,
    required this.image,
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbohydrates,
    required this.fat,
    required this.fiber,
    required this.sugar,
    required this.waterContent,
    required this.glycemicIndex,
    required this.vitamins,
    required this.minerals,
    required this.healthBenefits,
    required this.storageTips,
    required this.preparationTips,
    required this.recipes,
    required this.nutrientGap,
    required this.cautions,
  });

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      scientificName: json['scientificName']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      season: json['season']?.toString() ?? '',
      color: json['color']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
      availability: json['availability']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      calories: (json['calories'] as num?)?.toDouble() ?? 0,
      protein: (json['protein'] as num?)?.toDouble() ?? 0,
      carbohydrates: (json['carbohydrates'] as num?)?.toDouble() ?? 0,
      fat: (json['fat'] as num?)?.toDouble() ?? 0,
      fiber: (json['fiber'] as num?)?.toDouble() ?? 0,
      sugar: (json['sugar'] as num?)?.toDouble() ?? 0,
      waterContent: (json['waterContent'] as num?)?.toDouble() ?? 0,
      glycemicIndex: json['glycemicIndex']?.toString() ?? '',
      vitamins: Map<String, dynamic>.from(json['vitamins'] ?? {}),
      minerals: Map<String, dynamic>.from(json['minerals'] ?? {}),
      healthBenefits: List<String>.from(json['healthBenefits'] ?? []),
      storageTips: List<String>.from(json['storageTips'] ?? []),
      preparationTips: List<String>.from(json['preparationTips'] ?? []),
      recipes: List<String>.from(json['recipes'] ?? []),
      nutrientGap: List<String>.from(json['nutrientGap'] ?? []),
      cautions: List<String>.from(json['cautions'] ?? []),
    );
  }
}
