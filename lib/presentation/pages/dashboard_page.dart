import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/recipe_controller.dart';
import '../../design_system/app_colors.dart';
import '../../design_system/app_styles.dart';
import '../widgets/recipe_card.dart';
import 'add_recipe_page.dart';
import 'recipe_list_page.dart';
import 'recipe_detail_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Kita sembunyikan AppBar bawaan atau buat transparan agar mirip desain gambar
      // Atau bisa diganti title-nya menjadi COTS App jika ingin tetap ada AppBar standar
      appBar: AppBar(
        title: const Text("COTS Recipes - Reyner"),
        backgroundColor: AppColors.surface,
        elevation: 0,
        centerTitle: true,
      ),
      body: Consumer<RecipeController>(
        builder: (context, controller, child) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          // Hitung total gabungan Makan Siang & Malam
          final int lunchCount = controller.getCountByCategory("Makan Siang");
          final int dinnerCount = controller.getCountByCategory("Makan Malam");
          final int combinedCount = lunchCount + dinnerCount;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppStyles.cardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Header Bagian Atas (Judul & Link Daftar Resep)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Resep Masakan", 
                      style: TextStyle(
                        fontSize: 24, 
                        fontWeight: FontWeight.bold, 
                        color: AppColors.text
                      )
                    ),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => const RecipeListPage())
                      ),
                      child: const Text("Daftar Resep"),
                    )
                  ],
                ),

                const SizedBox(height: 16),
                
                // 2. Grid Statistik (2x2) sesuai gambar
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.4, // Mengatur rasio agar kartu agak melebar
                  children: [
                    // Kartu 1: Total Resep
                    _buildStatCard(
                      "Total Resep", 
                      "${controller.recipes.length}"
                    ),
                    // Kartu 2: Sarapan
                    _buildStatCard(
                      "Sarapan", 
                      "${controller.getCountByCategory("Sarapan")}"
                    ),
                    // Kartu 3: Makan Siang & Malam (Digabung)
                    _buildStatCard(
                      "Makan Siang &\nMalam", // \n untuk baris baru
                      "$combinedCount"
                    ),
                    // Kartu 4: Dessert
                    _buildStatCard(
                      "Dessert", 
                      "${controller.getCountByCategory("Dessert")}"
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // 3. Header Resep Terbaru
                const Text("Resep Terbaru", style: AppStyles.section),
                const SizedBox(height: 12),
                
                // 4. List Resep (Menggunakan Widget RecipeCard)
                ListView.builder(
                  shrinkWrap: true, 
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.recipes.take(4).length,
                  itemBuilder: (context, index) {
                    final recipe = controller.recipes[index];
                    return RecipeCard(
                      recipe: recipe,
                      onTap: () => Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => RecipeDetailPage(recipe: recipe))
                      ),
                    );
                  },
                )
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => const AddRecipePage())
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Widget Helper untuk Kartu Statistik
  Widget _buildStatCard(String title, String count) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppStyles.radius),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title, 
            style: AppStyles.body.copyWith(fontWeight: FontWeight.w600),
            maxLines: 2,
          ),
          Text(
            count, 
            style: AppStyles.title.copyWith(fontSize: 28, fontWeight: FontWeight.bold)
          ),
        ],
      ),
    );
  }
}