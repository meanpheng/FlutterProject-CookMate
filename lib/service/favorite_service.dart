import '../model/recipe.dart';
import '../model/saved_recipe.dart';

class FavoriteService {
  final List<SavedRecipe> _favorites = [];

  // Add recipe to favorites
  void addFavorite(Recipe recipe) {
    final normalizedName = recipe.name.trim().toLowerCase();
    bool alreadySaved = _favorites.any(
      (item) => item.recipe.name.trim().toLowerCase() == normalizedName,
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
    final normalizedName = recipeName.trim().toLowerCase();
    _favorites.removeWhere(
      (item) => item.recipe.name.trim().toLowerCase() == normalizedName,
    );
  }

  // Check whether recipe is favorite
  bool isFavorite(Recipe recipe) {
    final normalizedName = recipe.name.trim().toLowerCase();
    return _favorites.any(
      (item) => item.recipe.name.trim().toLowerCase() == normalizedName,
    );
  }

  // Get all favorite recipes
  List<SavedRecipe> getFavorites() {
    return List.unmodifiable(_favorites);
  }
}