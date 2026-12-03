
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

  // ingredients and allergens is when them optional add it in new list
  Recipe({
    required this.name,
    List<Ingredient>? ingredients,
    List<Allergen>? allergens,
    required this.description, 
    required this.cookingTimeMinute, 
    required this.mealtype,
  }) : ingredients = ingredients ?? [],
       allergens = allergens ?? [];
  
}