import 'package:flutter_test/flutter_test.dart';

import '../model/allergen.dart';
import '../model/ingredient.dart';
import '../service/kitchen_service.dart';

void main() {
  group('KitchenService', () {
    test('ignores null and duplicate allergies', () {
      final service = KitchenService();

      service.addAllergy(null);
      service.addAllergy(Allergen(name: ' Egg '));
      service.addAllergy(Allergen(name: 'egg'));

      expect(service.getAllergies(), hasLength(1));
    });

    test('adds and removes pantry ingredients case-insensitively', () {
      final service = KitchenService();

      service.addPantryItem(
        Ingredient(name: 'Rice', quantity: 1, unit: 'cup'),
      );
      service.addPantryItem(
        Ingredient(name: 'rice', quantity: 1, unit: 'cup'),
      );
      service.removePantryItem(' RICE ');

      expect(service.getPantryItems(), isEmpty);
    });
  });
}
