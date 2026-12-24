
import 'allergen.dart';
import 'ingredient.dart';

enum MealType {morning, afternoon, evening}

class Recipe {
  final String name;
  final List<Ingredient> ingredients;
  final List<Allergen> allergens;
  final String description;
  final int cookingTimeMinute;
  final MealType mealtype;
  final int servings;
  final List<String> instructure;

  // ingredients and allergens is when them optional add it in new list
 const Recipe({
    required this.name,
    required this.ingredients,
    required this.allergens,
    required this.description,
    required this.cookingTimeMinute,
    required this.mealtype,
    required this.servings,
    required this.instructure,
  });
}