import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/cafe_model.dart';
import '../models/cafe_detail_model.dart';
import '../models/cafe_menu_model.dart';

class CafeRepository {
  final Dio _dio;

  CafeRepository({Dio? dio}) : _dio = dio ?? Dio() {
    _dio.options.baseUrl = ApiConstants.baseUrl;
  }

  Future<List<Cafe>> getCafes() async {
    try {
      final response = await _dio.get(ApiConstants.cafesEndpoint);

      if (response.statusCode == 200) {
        final data = response.data;
        if (data != null && data['success'] == true && data['data'] != null) {
          final List<dynamic> cafesJson = data['data'];
          return cafesJson.map((json) => Cafe.fromJson(json)).toList();
        }
        return [];
      } else {
        throw Exception('Failed to load cafes');
      }
    } catch (e) {
      throw Exception('Error fetching cafes: $e');
    }
  }

  Future<CafeDetail> getCafeDetail(int id) async {
    try {
      final response = await _dio.get(ApiConstants.cafeDetailEndpoint(id));
      if (response.statusCode == 200) {
        final data = response.data;
        if (data != null && data['success'] == true && data['data'] != null) {
          return CafeDetail.fromJson(data['data']);
        }
        throw Exception('Invalid data format');
      } else {
        throw Exception('Failed to load cafe detail');
      }
    } catch (e) {
      throw Exception('Error fetching cafe detail: $e');
    }
  }

  Future<List<CafeMenu>> getCafeMenus(int id) async {
    try {
      final response = await _dio.get(ApiConstants.cafeMenusEndpoint(id));
      if (response.statusCode == 200) {
        final data = response.data;
        if (data != null && data['success'] == true && data['data'] != null) {
          final List<dynamic> menusJson = data['data'];
          return menusJson.map((json) => CafeMenu.fromJson(json)).toList();
        }
        return [];
      } else {
        throw Exception('Failed to load cafe menus');
      }
    } catch (e) {
      throw Exception('Error fetching cafe menus: $e');
    }
  }
}
