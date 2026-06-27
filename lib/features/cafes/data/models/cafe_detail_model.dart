class CafeDetail {
  final String name;
  final double rating;
  final int reviewCount;
  final String priceRange;
  final String area;
  final String category;
  final String thumbnail;
  final String description;
  final String address;
  final String hours;
  final String phone;
  final String instagram;

  CafeDetail({
    required this.name,
    required this.rating,
    required this.reviewCount,
    required this.priceRange,
    required this.area,
    required this.category,
    required this.thumbnail,
    required this.description,
    required this.address,
    required this.hours,
    required this.phone,
    required this.instagram,
  });

  factory CafeDetail.fromJson(Map<String, dynamic> json) {
    return CafeDetail(
      name: json['name'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      priceRange: json['priceRange'] ?? '',
      area: json['area'] ?? '',
      category: json['category'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      hours: json['hours'] ?? '',
      phone: json['phone'] ?? '',
      instagram: json['instagram'] ?? '',
    );
  }
}
