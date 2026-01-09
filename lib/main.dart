import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/recipe_controller.dart';
import 'design_system/app_colors.dart';
import 'presentation/pages/dashboard_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RecipeController()..fetchRecipes()),
      ],
      child: MaterialApp(
        title: 'COTS Recipes',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          useMaterial3: true,
        ),
        home: const DashboardPage(),
      ),
    );
  }
}