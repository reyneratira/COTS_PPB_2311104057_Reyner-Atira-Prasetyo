import 'package:flutter/material.dart';
import '../../../models/recipe.dart';
import '../../../design_system/app_styles.dart';

class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Resep")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(recipe.title, style: AppStyles.title.copyWith(fontSize: 24)),
            Chip(label: Text(recipe.category)),
            const SizedBox(height: 16),
            const Text("Bahan-bahan", style: AppStyles.section),
            Text(recipe.ingredients, style: AppStyles.body),
            const Divider(height: 32),
            const Text("Langkah-langkah", style: AppStyles.section),
            Text(recipe.steps, style: AppStyles.body),
            const Divider(height: 32),
            const Text("Catatan", style: AppStyles.section),
            Container(
              padding: const EdgeInsets.all(12),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.yellow.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.yellow.shade200),
              ),
              child: Text(
                recipe.note.isEmpty ? "-" : recipe.note,
                style: AppStyles.body,
              ),
            ),
            // Tombol edit bisa ditambahkan di sini untuk memanggil fungsi updateNote
          ],
        ),
      ),
    );
  }
}
