class Recipe {
  final String id;
  String name;
  String category;
  String ingredients;
  String instructions;
  int prepTime;
  String? imageUrl;  // Yangi maydon
  DateTime? createdAt;  // Qo'shimcha maydon

  Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.ingredients,
    required this.instructions,
    required this.prepTime,
    this.imageUrl,  // Opsional
    this.createdAt,  // Opsional
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'ingredients': ingredients,
        'instructions': instructions,
        'prepTime': prepTime,
        'imageUrl': imageUrl,
        'createdAt': createdAt?.millisecondsSinceEpoch ?? DateTime.now().millisecondsSinceEpoch,
      };

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
        id: json['id'],
        name: json['name'],
        category: json['category'],
        ingredients: json['ingredients'],
        instructions: json['instructions'],
        prepTime: json['prepTime'],
        imageUrl: json['imageUrl'],
        createdAt: json['createdAt'] != null 
            ? DateTime.fromMillisecondsSinceEpoch(json['createdAt'])
            : null,
      );
}
