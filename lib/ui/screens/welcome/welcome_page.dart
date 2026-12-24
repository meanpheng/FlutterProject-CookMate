import 'package:flutter/material.dart';

import '../../../service/favorite_service.dart';
import '../../../service/kitchen_service.dart';
import '../../../service/recipe_service.dart';
import '../home/home_page.dart';

class WelcomePage extends StatelessWidget {
  final KitchenService kitchenService;
  final RecipeService recipeService;
  final FavoriteService favoriteService;

  const WelcomePage({
    super.key,
    required this.kitchenService,
    required this.recipeService,
    required this.favoriteService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //desplay the menu icon
              Icon(
                Icons.restaurant_menu,
                size: 72,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),

              //dispaky the welcome mesage
              const Text(
                'Welcome to CookMate',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Find recipes that match your pantry and dietary needs.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push(  
                    MaterialPageRoute<void>(
                      builder: (context) => HomePage(
                        kitchenService: kitchenService,
                        recipeService: recipeService,
                        favoriteService: favoriteService,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.search),
                label: const Text('Cook'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
