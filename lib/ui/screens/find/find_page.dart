
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../model/allergen.dart';
import '../../../model/ingredient.dart';
import '../../../model/pantry_item.dart';
import '../../../model/recipe.dart';
import '../../../model/recipe_match.dart';
import '../../../service/favorite_service.dart';
import '../../../service/kitchen_service.dart';
import '../../../service/recipe_service.dart';
import '../recipe_detail/recipe_detail_page.dart';

class FindPage extends StatefulWidget {
  final KitchenService kitchenService;
  final RecipeService recipeService;
  final FavoriteService favoriteService;

  const FindPage({
    super.key,
    required this.kitchenService,
    required this.recipeService,
    required this.favoriteService,
  });

  @override
  State<FindPage> createState() {
    return _FindPageState();
  }
}

class _FindPageState extends State<FindPage> {
  int _peopleToServe = 1;
  String? _peopleError;

  final TextEditingController _ingredientController =
      TextEditingController();

  final TextEditingController _allergyController =
      TextEditingController();

  final TextEditingController _peopleController =
      TextEditingController(text: '1');

  // ADD INGREDIENT

  void _addIngredient() {
    String name = _ingredientController.text.trim();

    if (name.isEmpty) {
      return;
    }

    setState(() {
      widget.kitchenService.addPantryItem(
        Ingredient(
          name: name,
          quantity: 1,
          unit: 'item',
        ),
      );

      _ingredientController.clear();
    });
  }

  // REMOVE INGREDIENT

  void _removeIngredient(String name) {
    setState(() {
      widget.kitchenService.removePantryItem(name);
    });
  }

  // ADD ALLERGY

  void _addAllergy() {
    String name = _allergyController.text.trim();

    if (name.isEmpty) {
      return;
    }

    setState(() {
      widget.kitchenService.addAllergy(
        Allergen(name: name),
      );

      _allergyController.clear();
    });
  }

  // REMOVE ALLERGY

  void _removeAllergy(String name) {
    setState(() {
      widget.kitchenService.removeAllergy(name);
    });
  }

  // UPDATE NUMBER OF PEOPLE

  void _updatePeopleToServe(String value) {
    int? people = int.tryParse(value);

    setState(() {
      if (people == null || people < 1) {
        _peopleToServe = 0;
        _peopleError = 'Enter at least 1 person';
      } else {
        _peopleToServe = people;
        _peopleError = null;
      }
    });
  }

  // INCREASE OR DECREASE PEOPLE

  void _adjustPeopleToServe(int change) {
    int newPeople = _peopleToServe + change;

    if (newPeople < 1) {
      return;
    }

    setState(() {
      _peopleToServe = newPeople;
      _peopleError = null;

      _peopleController.text = newPeople.toString();
    });
  }

  // SAVE OR REMOVE FAVORITE

  void _toggleFavorite(Recipe recipe) {
    setState(() {
      if (widget.favoriteService.isFavorite(recipe)) {
        widget.favoriteService.removeFavorite(recipe.name);
      } else {
        widget.favoriteService.addFavorite(recipe);
      }
    });
  }

  // OPEN RECIPE DETAIL

  void _openRecipe(Recipe recipe) {
    if (_peopleToServe < 1) {
      setState(() {
        _peopleError = 'Enter at least 1 person';
      });
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return RecipeDetailPage(
            recipe: recipe,
            initialServings: _peopleToServe,
          );
        },
      ),
    );
  }

  // CLEAN UP CONTROLLERS

  @override
  void dispose() {
    _ingredientController.dispose();
    _allergyController.dispose();
    _peopleController.dispose();

    super.dispose();
  }

  // BUILD PAGE

  @override
  Widget build(BuildContext context) {
    List<PantryItem> pantryItems =
        widget.kitchenService.getPantryItems();

    List<Allergen> allergies =
        widget.kitchenService.getAllergies();

    List<RecipeMatch> matches =
        widget.recipeService.findMatches(
      pantryItems: pantryItems,
      allergies: allergies,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Find recipes'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // PAGE TITLE

          Text(
            'Find recipes',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Add ingredients you have. Recipes with your allergies will be hidden.',
            style: const TextStyle(fontSize: 14),
          ),

          const SizedBox(height: 16),

          // INGREDIENT INPUT

          TextField(
            key: const Key('ingredientInput'),
            controller: _ingredientController,
            textInputAction: TextInputAction.done,

            onSubmitted: (value) {
              _addIngredient();
            },

            decoration: InputDecoration(
              labelText: 'Ingredient',
              border: const OutlineInputBorder(),

              suffixIcon: TextButton(
                key: const Key('addIngredient'),
                onPressed: _addIngredient,
                child: const Text('Add'),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // SHOW INGREDIENTS

          if (pantryItems.isNotEmpty)
            Column(
              children: [
                for (var item in pantryItems)
                  Row(
                    children: [
                      Text(item.ingredient.name),

                      IconButton(
                        onPressed: () {
                          _removeIngredient(item.ingredient.name);
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
              ],
            ),

          const SizedBox(height: 16),

          // ALLERGY TITLE

          Text(
            'Allergies to avoid (optional)',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // ALLERGY INPUT

          TextField(
            key: const Key('allergyInput'),
            controller: _allergyController,
            textInputAction: TextInputAction.done,

            onSubmitted: (value) {
              _addAllergy();
            },

            decoration: InputDecoration(
              labelText: 'Allergy',
              border: const OutlineInputBorder(),

              suffixIcon: TextButton(
                key: const Key('addAllergy'),
                onPressed: _addAllergy,
                child: const Text('Add'),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // SHOW ALLERGIES

          if (allergies.isNotEmpty)
            Column(
              children: [
                for (var allergy in allergies)
                  Row(
                    children: [
                      Text(allergy.name),

                      IconButton(
                        onPressed: () {
                          _removeAllergy(allergy.name);
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
              ],
            ),

          const SizedBox(height: 16),

          // NUMBER OF PEOPLE

          Text(
            'People to serve',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          Row(
            children: [
              IconButton(
                onPressed: _peopleToServe > 1
                    ? () {
                        _adjustPeopleToServe(-1);
                      }
                    : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),

              Expanded(
                child: TextField(
                  key: const Key('findServingsInput'),
                  controller: _peopleController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,

                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],

                  onChanged: _updatePeopleToServe,

                  decoration: InputDecoration(
                    labelText: 'Number of people',
                    errorText: _peopleError,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),

              IconButton(
                key: const Key('increaseFindServings'),
                onPressed: () {
                  _adjustPeopleToServe(1);
                },
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // MATCHING RECIPES TITLE

          Text(
            'Matching recipes',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // CHECK MATCHING RECIPES

          if (pantryItems.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text('Add an ingredient to find recipes.'),
              ),
            )

          else if (matches.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'No recipes match your ingredients and allergies.',
                ),
              ),
            )

          else
            for (var match in matches)
              _recipeCard(match, _peopleToServe),
        ],
      ),
    );
  }

  // RECIPE CARD

  Widget _recipeCard(RecipeMatch match, int peopleToServe) {
    Recipe recipe = match.recipe;

    bool isFavorite =
        widget.favoriteService.isFavorite(recipe);

    String mealLabel = '';

    if (recipe.mealtype == MealType.morning) {
      mealLabel = 'Morning';
    } else if (recipe.mealtype == MealType.afternoon) {
      mealLabel = 'Afternoon';
    } else {
      mealLabel = 'Evening';
    }

    String matchedIngredients = '';

    for (var item in match.matchedIngredients) {
      if (matchedIngredients.isNotEmpty) {
        matchedIngredients += ', ';
      }

      matchedIngredients += item.name;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Row(
          children: [

            // RECIPE ICON

            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.green.shade100,
              child: const Icon(
                Icons.restaurant,
                color: Colors.green,
              ),
            ),

            const SizedBox(width: 14),

            // RECIPE INFORMATION

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    recipe.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(recipe.description),

                  const SizedBox(height: 8),

                  Text(
                    '$mealLabel · ${recipe.cookingTimeMinute} min',
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'Matched: $matchedIngredients',
                  ),

                  const SizedBox(height: 4),

                  Text(
                    peopleToServe == 1
                        ? 'For 1 person'
                        : 'For $peopleToServe people',
                  ),

                  const SizedBox(height: 8),

                  ElevatedButton(
                    onPressed: () {
                      _openRecipe(recipe);
                    },
                    child: const Text('View Recipe'),
                  ),
                ],
              ),
            ),

            // SAVE BUTTON

            TextButton.icon(
              onPressed: () {
                _toggleFavorite(recipe);
              },

              icon: Icon(
                isFavorite
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),

              label: Text(
                isFavorite ? 'Saved' : 'Save',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
