import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/recipe_service.dart';

class RecipeController extends ChangeNotifier {
  final RecipeService _service = RecipeService();

  List<Recipe> _recipes = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Recipe> get recipes => _recipes;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Filter recipes by category
  int getCountByCategory(String category) {
    return _recipes.where((r) => r.category == category).length;
  }

  Future<void> fetchRecipes() async {
    _isLoading = true;
    notifyListeners();
    try {
      _recipes = await _service.getRecipes();
      print('Fetched recipes: $_recipes'); // buat cek di terminal
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
      print('Error fetching recipes: $_errorMessage'); // buat cek di terminal
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addRecipe(Recipe recipe) async {
    bool success = await _service.addRecipe(recipe);
    if (success) await fetchRecipes(); // Refresh list
    return success;
  }

  Future<bool> updateRecipeNote(int id, String newNote) async {
    final success = await _service.updateNote(id, newNote);
    if (success) {
      await fetchRecipes(); 
      notifyListeners();
    }
    return success;
  }
}
