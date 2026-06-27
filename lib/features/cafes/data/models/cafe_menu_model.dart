class CafeMenu {
  final int id;
  final String name;
  final String description;
  final int price;
  final String category;
  final bool isRecommended;
  final String images;

  CafeMenu({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.isRecommended,
    required this.images,
  });

  factory CafeMenu.fromJson(Map<String, dynamic> json) {
    return CafeMenu(
      id: json['id'] as int,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      category: json['category'] ?? '',
      isRecommended: json['isRecommended'] ?? false,
      images: json['images'] ?? '',
    );
  }
}
