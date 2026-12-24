
// A recipe the user tapped the heart on
import 'recipe.dart';
 
 //This class stores a recipe that the user has saved as a favorite.
class SavedRecipe {
  final Recipe recipe;
  final DateTime savedAt;

  const SavedRecipe({required this.recipe, required this.savedAt});

}
