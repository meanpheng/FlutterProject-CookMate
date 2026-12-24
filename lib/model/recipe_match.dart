import 'ingredient.dart';
import 'recipe.dart';

// One recipe together with how well it matches the user's pantry
class RecipeMatch {
  final Recipe recipe;

  // Ingredients the user already has / still needs for this recipe
  final List<Ingredient> matchedIngredients ;
  final List<Ingredient> missingIngredients;

  const RecipeMatch({
    required this.recipe,
    this.matchedIngredients = const [],
    this.missingIngredients = const [],
  });

   // It returns the number of matched ingredients.
  int get isFullMatch => matchedIngredients.length;
}
