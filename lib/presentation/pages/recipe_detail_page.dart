import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/recipe.dart';
import '../../controllers/recipe_controller.dart'; // Import controller
import '../../design_system/app_styles.dart';
import '../../design_system/app_colors.dart';

class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    // Bungkus dengan Consumer agar saat data di-refresh, halaman ini ikut terupdate
    return Consumer<RecipeController>(
      builder: (context, controller, child) {
        // Cari data resep terbaru berdasarkan ID agar catatan update real-time
        // Jika tidak ketemu (misal dihapus), pakai data lama (fallback)
        final currentRecipe = controller.recipes.firstWhere(
          (r) => r.id == recipe.id,
          orElse: () => recipe,
        );

        return Scaffold(
          appBar: AppBar(title: const Text("Detail Resep")),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentRecipe.title,
                  style: AppStyles.title.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 8),
                Chip(
                  label: Text(currentRecipe.category),
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  labelStyle: const TextStyle(color: AppColors.primary),
                ),
                const SizedBox(height: 16),

                const Text("Bahan-bahan", style: AppStyles.section),
                const SizedBox(height: 4),
                Text(currentRecipe.ingredients, style: AppStyles.body),
                const Divider(height: 32),

                const Text("Langkah-langkah", style: AppStyles.section),
                const SizedBox(height: 4),
                Text(currentRecipe.steps, style: AppStyles.body),
                const Divider(height: 32),

                // --- BAGIAN CATATAN DENGAN TOMBOL EDIT ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Catatan", style: AppStyles.section),
                    IconButton(
                      icon: const Icon(
                        Icons.edit,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      onPressed: () =>
                          _showEditNoteDialog(context, currentRecipe),
                      tooltip: "Edit Catatan",
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.yellow.shade200),
                  ),
                  child: Text(
                    (currentRecipe.note.isEmpty)
                        ? "Belum ada catatan"
                        : currentRecipe.note,
                    style: AppStyles.body,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- FUNGSI MENAMPILKAN POPUP EDIT ---
  void _showEditNoteDialog(BuildContext context, Recipe recipe) {
    final TextEditingController noteController = TextEditingController(
      text: recipe.note,
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Catatan"),
          content: TextField(
            controller: noteController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: "Tambahkan catatan...",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              onPressed: () async {
                // 1. Ambil controller
                final controller = context.read<RecipeController>();

                // 2. Tampilkan loading (opsional, atau langsung tutup dialog)
                Navigator.pop(context);

                // 3. Panggil fungsi update
                if (recipe.id != null) {
                  bool success = await controller.updateRecipeNote(
                    recipe.id!,
                    noteController.text,
                  );

                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Catatan berhasil diperbarui"),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Gagal memperbarui catatan"),
                      ),
                    );
                  }
                }
              },
              child: const Text(
                "Simpan",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
