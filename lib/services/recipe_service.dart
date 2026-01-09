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

    print('Response Status: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Recipe.fromJson(e)).toList();
    } else {
      throw Exception('Gagal: ${response.statusCode} - ${response.body}');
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

  // Sesuai API 3 - PATCH
  Future<bool> updateNote(int id, String newNote) async {
    // URL harus menyertakan query param ?id=eq.ID
    final url = Uri.parse('${AppConstants.baseUrl}/recipes?id=eq.$id');

    print("Patching Note to: $url"); // Debug URL

    try {
      final response = await http.patch(
        url,
        headers: AppConstants
            .headers, // Header wajib
        body: json.encode({
          "note":
              newNote, // body berisi field yang bisa diupdate dalam format JSON
        }),
      );

      print("Patch Response: ${response.statusCode} ${response.body}"); // buat cek di terminal
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      print("Error patching note: $e");
      return false;
    }
  }
}
