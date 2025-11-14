import 'dart:convert';
import 'package:http/http.dart' as http;

class MealApiService {
  static const String _baseUrl = "https://www.themealdb.com/api/json/v1/1";

  // Fetch categories (treat as restaurants)
  Future<List<String>> fetchCategories() async {
    final response = await http.get(Uri.parse("$_baseUrl/categories.php"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List categories = data['categories'];
      //  return names for simplicity
      return categories.map<String>((c) => c['strCategory'] as String).toList();
    } else {
      throw Exception("Failed to load categories");
    }
  }

  // Fetch meals (menu items) for a given category
  Future<List<Map<String, dynamic>>> fetchMealsByCategory(String category) async {
    final response = await http.get(Uri.parse("$_baseUrl/filter.php?c=$category"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List meals = data['meals'];
      return meals.map<Map<String, dynamic>>((m) => {
        'id': m['idMeal'],
        'name': m['strMeal'],
        'image': m['strMealThumb'],
      }).toList();
    } else {
      throw Exception("Failed to load meals");
    }
  }

  // Optional: Fetch meal details
  Future<Map<String, dynamic>> fetchMealDetails(String id) async {
    final response = await http.get(Uri.parse("$_baseUrl/lookup.php?i=$id"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['meals'][0];
    } else {
      throw Exception("Failed to load meal details");
    }
  }
}
