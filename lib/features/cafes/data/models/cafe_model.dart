class Cafe {
  final int id;
  final String name;
  final double rating;
  final int reviewCount;
  final String priceRange;
  final String area;
  final String category;
  final String thumbnail;

  Cafe({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviewCount,
    required this.priceRange,
    required this.area,
    required this.category,
    required this.thumbnail,
  });

  factory Cafe.fromJson(Map<String, dynamic> json) {
    return Cafe(
      id: json['id'] as int,
      name: json['name'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      priceRange: json['priceRange'] as String,
      area: json['area'] as String,
      category: json['category'] as String,
      thumbnail: json['thumbnail'] as String,
    );
  }
}
