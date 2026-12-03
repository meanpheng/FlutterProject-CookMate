import '../model/allergen.dart';
import '../model/ingredient.dart';
import '../model/recipe.dart';

class RecipeData {
  static final List<Recipe> recipes = [
    // MORNING RECIPES

    Recipe(
      name: 'Egg Rice Bowl',
      ingredients: [
        Ingredient(name: 'Rice'),
        Ingredient(name: 'Egg'),
        Ingredient(name: 'Garlic'),
      ],
      allergens: [
        Allergen(name: 'Egg'),
      ],
      description: 'A simple and delicious egg rice bowl.',
      cookingTimeMinute: 15,
      mealtype: MealType.morning,
    ),

    Recipe(
      name: 'Avocado Egg Toast',
      ingredients: [
        Ingredient(name: 'Avocado'),
        Ingredient(name: 'Egg'),
        Ingredient(name: 'Bread'),
      ],
      allergens: [
        Allergen(name: 'Egg'),
        Allergen(name: 'Gluten'),
      ],
      description: 'Healthy toast with avocado and egg.',
      cookingTimeMinute: 10,
      mealtype: MealType.morning,
    ),

    Recipe(
      name: 'Peanut Butter Toast',
      ingredients: [
        Ingredient(name: 'Bread'),
        Ingredient(name: 'Peanut Butter'),
        Ingredient(name: 'Milk'),
      ],
      allergens: [
        Allergen(name: 'Peanuts'),
        Allergen(name: 'Dairy'),
        Allergen(name: 'Gluten'),
      ],
      description: 'Simple toast with peanut butter.',
      cookingTimeMinute: 5,
      mealtype: MealType.morning,
    ),

    // AFTERNOON RECIPES

    Recipe(
      name: 'Chicken Fried Rice',
      ingredients: [
        Ingredient(name: 'Rice'),
        Ingredient(name: 'Egg'),
        Ingredient(name: 'Chicken'),
        Ingredient(name: 'Garlic'),
      ],
      allergens: [
        Allergen(name: 'Egg'),
      ],
      description: 'Fried rice with chicken and vegetables.',
      cookingTimeMinute: 20,
      mealtype: MealType.afternoon,
    ),

    Recipe(
      name: 'Tomato Garlic Pasta',
      ingredients: [
        Ingredient(name: 'Tomato'),
        Ingredient(name: 'Garlic'),
        Ingredient(name: 'Pasta'),
        Ingredient(name: 'Olive Oil'),
      ],
      allergens: [
        Allergen(name: 'Gluten'),
      ],
      description: 'Easy pasta with tomato and garlic.',
      cookingTimeMinute: 20,
      mealtype: MealType.afternoon,
    ),

    // EVENING RECIPES

    Recipe(
      name: 'Garlic Egg Fried Rice',
      ingredients: [
        Ingredient(name: 'Rice'),
        Ingredient(name: 'Egg'),
        Ingredient(name: 'Garlic'),
      ],
      allergens: [
        Allergen(name: 'Egg'),
      ],
      description: 'Quick garlic fried rice for dinner.',
      cookingTimeMinute: 15,
      mealtype: MealType.evening,
    ),

    Recipe(
      name: 'Creamy Chicken Rice',
      ingredients: [
        Ingredient(name: 'Rice'),
        Ingredient(name: 'Chicken'),
        Ingredient(name: 'Cream'),
      ],
      allergens: [
        Allergen(name: 'Dairy'),
      ],
      description: 'Creamy chicken served with rice.',
      cookingTimeMinute: 25,
      mealtype: MealType.evening,
    ),
  ];
}