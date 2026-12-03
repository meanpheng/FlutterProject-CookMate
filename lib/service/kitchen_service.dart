import '../model/allergen.dart';
import '../model/ingredient.dart';
import '../model/pantry_item.dart';

class KitchenService {
  final List<PantryItem> _pantryItems = [];
  final List<Allergen> _allergies = [];

  // Add ingredient to pantry
  void addPantryItem(Ingredient ingredient) {
    bool alreadyExists = _pantryItems.any(
      (item) =>
          item.ingredient.name.toLowerCase() ==
          ingredient.name.toLowerCase(),
    );

    if (!alreadyExists) {
      _pantryItems.add(
        PantryItem(ingredient: ingredient),
      );
    }
  }

  // Remove ingredient from pantry
  void removePantryItem(String ingredientName) {
    _pantryItems.removeWhere(
      (item) =>
          item.ingredient.name.toLowerCase() ==
          ingredientName.toLowerCase(),
    );
  }

  // Get all pantry ingredients
  List<PantryItem> getPantryItems() {
    return List.unmodifiable(_pantryItems);
  }

  // Add allergy
  void addAllergy(Allergen allergy) {
    bool alreadyExists = _allergies.any(
      (item) =>
          item.name.toLowerCase() == allergy.name.toLowerCase(),
    );

    if (!alreadyExists) {
      _allergies.add(allergy);
    }
  }

  // Remove allergy
  void removeAllergy(String allergyName) {
    _allergies.removeWhere(
      (item) => item.name.toLowerCase() == allergyName.toLowerCase(),
    );
  }

  // Get all allergies
  List<Allergen> getAllergies() {
    return List.unmodifiable(_allergies);
  }
}