import '../model/recipe.dart';
import '../model/saved_recipe.dart';

class FavoriteService {
  final List<SavedRecipe> _favorites = [];

  // Add recipe to favorites
  void addFavorite(Recipe recipe) {
    bool alreadySaved = _favorites.any(
      (item) => item.recipe.name == recipe.name,
    );

    if (!alreadySaved) {
      _favorites.add(
        SavedRecipe(
          recipe: recipe,
          savedAt: DateTime.now(),
        ),
      );
    }
  }

  // Remove recipe from favorites
  void removeFavorite(String recipeName) {
    _favorites.removeWhere(
      (item) => item.recipe.name == recipeName,
    );
  }

  // Check whether recipe is favorite
  bool isFavorite(Recipe recipe) {
    return _favorites.any(
      (item) => item.recipe.name == recipe.name,
    );
  }

  // Get all favorite recipes
  List<SavedRecipe> getFavorites() {
    return List.unmodifiable(_favorites);
  }
}