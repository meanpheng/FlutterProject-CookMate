import '../data/recipe_data.dart';
import '../model/allergen.dart';
import '../model/recipe.dart';
import '../model/ingredient.dart';
import '../model/pantry_item.dart';
import '../model/recipe_match.dart';

class RecipeService {

  // Get all recipes from data folder
  List<Recipe> getAllRecipes() {
    return List.unmodifiable(RecipeData.recipes);
  }

  // Get recipes by meal type
  List<Recipe> getRecipesByMealType(MealType mealType) {
    return RecipeData.recipes
        .where((recipe) => recipe.mealtype == mealType)
        .toList();
  }

  // Check whether recipe contains user's allergy
  bool _hasAllergy(Recipe recipe, List<Allergen> userAllergies) {
    return recipe.allergens.any(
      (recipeAllergy) => userAllergies.any(
        (userAllergy) =>
            recipeAllergy.name.toLowerCase() ==
            userAllergy.name.toLowerCase(),
      ),
    );
  }

  // Recommend recipes based on meal time, pantry, and allergies
  List<RecipeMatch> findMatches({
    required List<PantryItem> pantryItems,
    required List<Allergen> allergies,
    required MealType mealType,
  }) {
    List<RecipeMatch> results = [];

    // Get recipes for selected meal time
    List<Recipe> mealRecipes = getRecipesByMealType(mealType);

    for (Recipe recipe in mealRecipes) {

      // Skip recipes that contain user's allergies
      if (_hasAllergy(recipe, allergies)) {
        continue;
      }

      List<Ingredient> matchedIngredients = [];
      List<Ingredient> missingIngredients = [];

      // Compare recipe ingredients with pantry
      for (Ingredient ingredient in recipe.ingredients) {
        bool hasIngredient = pantryItems.any(
          (item) =>
              item.ingredient.name.toLowerCase() ==
              ingredient.name.toLowerCase(),
        );

        if (hasIngredient) {
          matchedIngredients.add(ingredient);
        } else {
          missingIngredients.add(ingredient);
        }
      }

      // Recommend recipes with at least one matching ingredient
      if (matchedIngredients.isNotEmpty) {
        results.add(
          RecipeMatch(
            recipe: recipe,
            matchedIngredients: matchedIngredients,
            missingIngredients: missingIngredients,
          ),
        );
      }
    }

    // Show recipes with more matching ingredients first
    results.sort(
      (a, b) => b.matchedIngredients.length.compareTo(
        a.matchedIngredients.length,
      ),
    );

    return results;
  }
}