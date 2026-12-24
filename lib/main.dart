import 'package:flutter/material.dart';

import 'service/favorite_service.dart';
import 'service/kitchen_service.dart';
import 'service/recipe_service.dart';
import 'ui/screens/welcome/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: WelcomePage(
        kitchenService: KitchenService(),
        recipeService: RecipeService(),
        favoriteService: FavoriteService(),
      ),
    );
  }
}
