class ApiConstants {
  static const String baseUrl = 'https://afg-api.vercel.app';
  static const String cafesEndpoint = '/api/cafes';

  static String cafeDetailEndpoint(int id) => '/api/cafes/$id';
  static String cafeMenusEndpoint(int id) => '/api/cafes/$id/menus';

  // These are derived from the API response to provide filtering
  static const List<String> cafeCategories = [
    'Semua',
    'industrial',
    'slowbar',
    '24-jam',
    'cafe-eatery',
    'rooftop',
    'coffee-shop',
  ];
}
