import '../model/allergen.dart';
import '../model/ingredient.dart';
import '../model/pantry_item.dart';

class KitchenService {
  final List<PantryItem> _pantryItems = [];
  final List<Allergen> _allergies = [];

  // Add ingredient to pantry
  void addPantryItem(Ingredient ingredient) {
    final normalizedName = ingredient.name.trim().toLowerCase();
    if (normalizedName.isEmpty) return;

    bool alreadyExists = _pantryItems.any(
      (item) =>
          item.ingredient.name.trim().toLowerCase() == normalizedName,
    );

    if (!alreadyExists) {
      _pantryItems.add(
        PantryItem(ingredient: ingredient),
      );
    }
  }

  // Remove ingredient from pantry
  void removePantryItem(String ingredientName) {
    final normalizedName = ingredientName.trim().toLowerCase();
    _pantryItems.removeWhere(
      (item) =>
          item.ingredient.name.trim().toLowerCase() == normalizedName,
    );
  }

  // Get all pantry ingredients
  List<PantryItem> getPantryItems() {
    return List.unmodifiable(_pantryItems);
  }

  // Add allergy note make it to optional
  void addAllergy(Allergen? allergy) {
    if (allergy == null) return;

    final normalizedName = allergy.name.trim().toLowerCase();
    if (normalizedName.isEmpty) return;

    final alreadyExists = _allergies.any(
      (item) => item.name.trim().toLowerCase() == normalizedName,
    );

    if (!alreadyExists) _allergies.add(allergy);
  }

  // Remove allergy
  void removeAllergy(String allergyName) {
    final normalizedName = allergyName.trim().toLowerCase();
    _allergies.removeWhere(
      (item) => item.name.trim().toLowerCase() == normalizedName,
    );
  }

  // Get all allergies
  List<Allergen> getAllergies() {
    return List.unmodifiable(_allergies);
  }
}