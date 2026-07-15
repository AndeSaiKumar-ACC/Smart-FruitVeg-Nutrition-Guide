import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000';

  static Future<List<dynamic>> fetchFoods() async {
    final response = await http.get(Uri.parse('$baseUrl/foods'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    throw Exception('Failed to load foods');
  }

  static Future<List<dynamic>> searchFoods(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/foods/search?query=$query'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    throw Exception('Failed to search foods');
  }

  static Future<dynamic> fetchFoodById(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/foods/$id'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load food');
  }
}
