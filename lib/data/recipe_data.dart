import '../model/allergen.dart';
import '../model/ingredient.dart';
import '../model/recipe.dart';

class RecipeData {
  static final List<Recipe> recipes = [
    // MORNING RECIPES

    Recipe(
      name: 'Egg Rice Bowl',
      ingredients: [
        Ingredient(name: 'Rice', quantity: 200, unit: 'grams'),
        Ingredient(name: 'Egg', quantity: 2, unit: 'pieces'),
        Ingredient(name: 'Garlic', quantity: 2, unit: 'cloves'),
      ],
      allergens: [
      ],
      description: 'A simple and delicious egg rice bowl.',
      cookingTimeMinute: 15,
      mealtype: MealType.morning,
      servings: 1,
      instructure: [
        'Wash and cook the rice.',
        'Crack two eggs into a bowl and beat them.',
        'Chop the garlic into small pieces.',
        'Heat oil in a pan and fry the garlic.',
        'Add the eggs and cook until done.',
        'Add the cooked rice and mix well.',
        'Serve in a bowl.',
      ],
    ),

    Recipe(
      name: 'Avocado Egg Toast',
      ingredients: [
        Ingredient(name: 'Avocado', quantity: 1, unit: 'piece'),
        Ingredient(name: 'Egg', quantity: 1, unit: 'piece'),
        Ingredient(name: 'Bread', quantity: 2, unit: 'slices'),
      ],
      allergens: [
        Allergen(name: 'Egg'),
        Allergen(name: 'Gluten'),
      ],
      description: 'Healthy toast with avocado and egg.',
      cookingTimeMinute: 10,
      mealtype: MealType.morning,
      servings: 1,
      instructure: [
        'Toast two slices of bread.',
        'Cut the avocado and remove the seed.',
        'Mash the avocado with a fork.',
        'Cook the egg in a pan.',
        'Spread the avocado on the toast.',
        'Place the egg on top and serve.',
      ],
    ),

    Recipe(
      name: 'Peanut Butter Toast',
      ingredients: [
        Ingredient(name: 'Bread', quantity: 2, unit: 'slices'),
        Ingredient(name: 'Peanut Butter', quantity: 2, unit: 'tablespoons'),
        Ingredient(name: 'Milk', quantity: 150, unit: 'ml'),
      ],
      allergens: [
        Allergen(name: 'Peanuts'),
        Allergen(name: 'Dairy'),
        Allergen(name: 'Gluten'),
      ],
      description: 'Simple toast with peanut butter.',
      cookingTimeMinute: 5,
      mealtype: MealType.morning,
      servings: 1,
      instructure: [
        'Toast two slices of bread.',
        'Spread peanut butter on each slice.',
        'Pour milk into a glass.',
        'Serve together.',
      ],
    ),

    // AFTERNOON RECIPES

    Recipe(
      name: 'Chicken Fried Rice',
      ingredients: [
        Ingredient(name: 'Rice', quantity: 200, unit: 'grams'),
        Ingredient(name: 'Egg', quantity: 1, unit: 'piece'),
        Ingredient(name: 'Chicken', quantity: 100, unit: 'grams'),
        Ingredient(name: 'Garlic', quantity: 2, unit: 'cloves'),
      ],
      allergens: [
        Allergen(name: 'Egg'),
      ],
      description: 'Fried rice with chicken and vegetables.',
      cookingTimeMinute: 20,
      mealtype: MealType.afternoon,
      servings: 1,
      instructure: [
        'Cook the rice and set it aside.',
        'Cut the chicken into small pieces.',
        'Chop the garlic.',
        'Heat oil in a pan and fry the garlic.',
        'Add chicken and cook thoroughly.',
        'Add the egg and stir.',
        'Add rice and mix everything together.',
        'Serve while hot.',
      ],
    ),

    Recipe(
      name: 'Tomato Garlic Pasta',
      ingredients: [
        Ingredient(name: 'Tomato', quantity: 2, unit: 'pieces'),
        Ingredient(name: 'Garlic', quantity: 2, unit: 'cloves'),
        Ingredient(name: 'Pasta', quantity: 150, unit: 'grams'),
        Ingredient(name: 'Olive Oil', quantity: 1, unit: 'tablespoon'),
      ],
      allergens: [
        Allergen(name: 'Gluten'),
      ],
      description: 'Easy pasta with tomato and garlic.',
      cookingTimeMinute: 20,
      mealtype: MealType.afternoon,
      servings: 1,
      instructure: [
        'Boil water in a pot.',
        'Add pasta and cook according to the package.',
        'Chop tomatoes and garlic.',
        'Heat olive oil in a pan.',
        'Fry garlic and add tomatoes.',
        'Add the cooked pasta.',
        'Mix well and serve.',
      ],
    ),

    // EVENING RECIPES

    Recipe(
      name: 'Garlic Egg Fried Rice',
      ingredients: [
        Ingredient(name: 'Rice', quantity: 200, unit: 'grams'),
        Ingredient(name: 'Egg', quantity: 2, unit: 'pieces'),
        Ingredient(name: 'Garlic', quantity: 2, unit: 'cloves'),
      ],
      allergens: [
        Allergen(name: 'Egg'),
      ],
      description: 'Quick garlic fried rice for dinner.',
      cookingTimeMinute: 15,
      mealtype: MealType.evening,
      servings: 1,
      instructure: [
        'Prepare cooked rice.',
        'Chop the garlic.',
        'Beat the eggs in a bowl.',
        'Heat oil in a pan.',
        'Fry the garlic.',
        'Add eggs and stir.',
        'Add rice and mix well.',
        'Serve hot.',
      ],
    ),

    Recipe(
      name: 'Creamy Chicken Rice',
      ingredients: [
        Ingredient(name: 'Rice', quantity: 200, unit: 'grams'),
        Ingredient(name: 'Chicken', quantity: 150, unit: 'grams'),
        Ingredient(name: 'Cream', quantity: 100, unit: 'ml'),
      ],
      allergens: [
        Allergen(name: 'Dairy'),
      ],
      description: 'Creamy chicken served with rice.',
      cookingTimeMinute: 25,
      mealtype: MealType.evening,
      servings: 1,
      instructure: [
        'Cook the rice.',
        'Cut the chicken into small pieces.',
        'Heat oil in a pan.',
        'Cook the chicken thoroughly.',
        'Add cream and stir gently.',
        'Cook until the sauce thickens.',
        'Serve with rice.',
      ],
    ),
  ];
}