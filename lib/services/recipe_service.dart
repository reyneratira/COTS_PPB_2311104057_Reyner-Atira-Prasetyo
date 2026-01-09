import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_constants.dart';
import '../models/recipe.dart';

class RecipeService {
  // Get all recipes - API 1
  Future<List<Recipe>> getRecipes() async {
    final response = await http.get(
      Uri.parse('${AppConstants.baseUrl}/recipes?select=*'),
      headers: AppConstants.headers,
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Recipe.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data resep');
    }
  }

  Future<bool> addRecipe(Recipe recipe) async {
    final response = await http.post(
      Uri.parse('${AppConstants.baseUrl}/recipes'),
      headers: AppConstants.headers,
      body: json.encode(recipe.toJson()),
    );
    return response.statusCode == 201;
  }

  // Sesuai API 3 - PATCH Update Task (Edit: catatan) [cite: 191]
  Future<bool> updateNote(int id, String newNote) async {
    final response = await http.patch(
      Uri.parse('${AppConstants.baseUrl}/recipes?id=eq.$id'),
      headers: AppConstants.headers,
      body: json.encode({'note': newNote}),
    );
    return response.statusCode == 200 || response.statusCode == 204;
  }
}
