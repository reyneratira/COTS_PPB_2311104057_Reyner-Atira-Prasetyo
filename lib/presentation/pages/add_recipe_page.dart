import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../controllers/recipe_controller.dart';
import '../../../models/recipe.dart';
//import '../../design_system/app_styles.dart';

class AddRecipePage extends StatefulWidget {
  const AddRecipePage({super.key});

  @override
  State<AddRecipePage> createState() => _AddRecipePageState();
}

class _AddRecipePageState extends State<AddRecipePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _stepsController = TextEditingController();
  final _noteController = TextEditingController();
  String _selectedCategory = 'Sarapan';

  final List<String> _categories = ['Sarapan', 'Makan Siang', 'Makan Malam', 'Dessert'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Resep")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Judul Resep', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Harap isi judul' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategory,
                decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()),
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ingredientsController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Bahan-bahan', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Harap isi bahan' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stepsController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Langkah-langkah', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Harap isi langkah' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(labelText: 'Catatan (Opsional)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2FBBFF)), // Primary color
                  onPressed: _submit,
                  child: const Text("Simpan Resep", style: TextStyle(color: Colors.white)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final recipe = Recipe(
        title: _titleController.text,
        category: _selectedCategory,
        ingredients: _ingredientsController.text,
        steps: _stepsController.text,
        note: _noteController.text,
      );

      final success = await context.read<RecipeController>().addRecipe(recipe);
      if (success && mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Resep berhasil disimpan")));
      }
    }
  }
}