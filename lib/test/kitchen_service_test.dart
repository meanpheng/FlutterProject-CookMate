
import 'package:test/test.dart';

import '../model/allergen.dart';
import '../model/ingredient.dart';
import '../model/pantry_item.dart';
import '../model/recipe.dart';
import '../service/recipe_service.dart';

void main() {
  final recipeService = RecipeService();

  test('Should return only morning recipes', () {
    final results = recipeService.getRecipesByMealType(
      MealType.morning,
    );

    expect(results.isNotEmpty, true);

    for (var recipe in results) {
      expect(recipe.mealtype, MealType.morning);
    }
  });

  test('Should return only afternoon recipes', () {
    final results = recipeService.getRecipesByMealType(
      MealType.afternoon,
    );

    expect(results.isNotEmpty, true);

    for (var recipe in results) {
      expect(recipe.mealtype, MealType.afternoon);
    }
  });

  test('Should return only evening recipes', () {
    final results = recipeService.getRecipesByMealType(
      MealType.evening,
    );

    expect(results.isNotEmpty, true);

    for (var recipe in results) {
      expect(recipe.mealtype, MealType.evening);
    }
  });

  test('Should exclude recipes containing user allergies', () {
    final results = recipeService.findMatches(
      pantryItems: [
        PantryItem(ingredient: Ingredient(name: 'Bread')),
        PantryItem(ingredient: Ingredient(name: 'Peanut Butter')),
      ],
      allergies: [Allergen(name: 'Peanuts')],
      mealType: MealType.morning,
    );

    expect(
      results.any((match) =>
          match.recipe.name == 'Peanut Butter Toast'),
      false,
    );
  });

  test('Should count matching pantry ingredients', () {
    final results = recipeService.findMatches(
      pantryItems: [
        PantryItem(ingredient: Ingredient(name: 'Rice')),
        PantryItem(ingredient: Ingredient(name: 'Egg')),
      ],
      allergies: [],
      mealType: MealType.morning,
    );

    final eggRice = results.firstWhere(
      (match) => match.recipe.name == 'Egg Rice Bowl',
    );

    expect(eggRice.matchedIngredients.length, 2);
  });

  test('Should show missing ingredients', () {
    final results = recipeService.findMatches(
      pantryItems: [
        PantryItem(ingredient: Ingredient(name: 'Rice')),
        PantryItem(ingredient: Ingredient(name: 'Egg')),
      ],
      allergies: [],
      mealType: MealType.morning,
    );

    final eggRice = results.firstWhere(
      (match) => match.recipe.name == 'Egg Rice Bowl',
    );

    expect(
      eggRice.missingIngredients.map((e) => e.name).toList(),
      ['Garlic'],
    );
  });

}
