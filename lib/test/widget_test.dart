import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../data/recipe_data.dart';
import '../main.dart';
import '../model/allergen.dart';
import '../model/ingredient.dart';
import '../service/favorite_service.dart';
import '../service/kitchen_service.dart';
import '../service/recipe_service.dart';
import '../ui/screens/find/find_page.dart';
import '../ui/screens/home/home_page.dart';
import '../ui/screens/recipe_detail/recipe_detail_page.dart';

void main() {
  testWidgets('recipe details page hides allergens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: RecipeDetailPage(recipe: RecipeData.recipes[1])),
    );

    expect(find.text('Allergens'), findsNothing);
    expect(find.text('Instructions'), findsOneWidget);
  });

  testWidgets('serving input scales ingredient quantities', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: RecipeDetailPage(recipe: RecipeData.recipes[1])),
    );

    await tester.enterText(find.byKey(const Key('servingsInput')), '4');
    await tester.pump();

    expect(find.text('4 servings'), findsOneWidget);
    expect(find.text('Bread — 8 slices'), findsOneWidget);
  });

  testWidgets('serving controls increase and decrease people count', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: RecipeDetailPage(recipe: RecipeData.recipes[1])),
    );

    await tester.tap(find.byKey(const Key('increaseServings')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('increaseServings')));
    await tester.pump();

    expect(find.text('3 servings'), findsOneWidget);
    expect(find.text('Bread — 6 slices'), findsOneWidget);

    await tester.tap(find.byKey(const Key('decreaseServings')));
    await tester.pump();

    expect(find.text('2 servings'), findsOneWidget);
    expect(find.text('Bread — 4 slices'), findsOneWidget);
  });

  testWidgets('CookMate opens the home page from welcome', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to CookMate'), findsOneWidget);

    await tester.tap(find.text('Cook'));
    await tester.pumpAndSettle();

    expect(find.text('Recommended recipes'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            const {
              'Good morning!',
              'Good afternoon!',
              'Good evening!',
            }.contains(widget.data),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Egg Rice Bowl'));
    await tester.pumpAndSettle();

    expect(find.text('Ingredients'), findsOneWidget);
    expect(find.text('Instructions'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to recipes'));
    await tester.pumpAndSettle();

    expect(find.text('Recommended recipes'), findsOneWidget);

    final eggRiceCard = find.ancestor(
      of: find.text('Egg Rice Bowl'),
      matching: find.byType(Card),
    );
    await tester.tap(
      find.descendant(
        of: eggRiceCard,
        matching: find.byTooltip('Add favorite'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Saved recipes'), findsOneWidget);
    expect(find.text('Egg Rice Bowl'), findsOneWidget);

    await tester.tap(find.text('Cook'));
    await tester.pumpAndSettle();

    expect(find.text('Recommended recipes'), findsOneWidget);
    expect(find.text('Egg Rice Bowl'), findsOneWidget);
  });

  testWidgets('Cook page filters recipes by meal time', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          kitchenService: KitchenService(),
          recipeService: RecipeService(),
          favoriteService: FavoriteService(),
        ),
      ),
    );

    expect(find.text('Egg Rice Bowl'), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Afternoon'));
    await tester.pumpAndSettle();

    expect(find.text('Chicken Fried Rice'), findsOneWidget);
    expect(find.text('Egg Rice Bowl'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.pumpAndSettle();

    expect(find.text('Egg Rice Bowl'), findsOneWidget);
  });

  testWidgets('Find tab adds ingredients and excludes allergy matches', (
    WidgetTester tester,
  ) async {
    final kitchenService = KitchenService();
    final recipeService = RecipeService();

    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          kitchenService: kitchenService,
          recipeService: recipeService,
          favoriteService: FavoriteService(),
        ),
      ),
    );
    await tester.tap(find.text('Find'));
    await tester.pumpAndSettle();

    expect(find.byType(FindPage), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.enterText(find.byKey(const Key('ingredientInput')), 'Bread');
    await tester.tap(find.byKey(const Key('addIngredient')));
    await tester.pumpAndSettle();

    expect(kitchenService.getPantryItems(), hasLength(1));
    expect(
      recipeService.findMatches(
        pantryItems: kitchenService.getPantryItems(),
        allergies: kitchenService.getAllergies(),
      ),
      isNotEmpty,
    );
    await tester.drag(find.byType(ListView).first, const Offset(0, -180));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('allergyInput')), 'Egg');
    await tester.tap(find.byKey(const Key('addAllergy')));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(find.text('Peanut Butter Toast'), findsOneWidget);
    expect(find.text('Avocado Egg Toast'), findsNothing);
  });

  testWidgets('Find serving selection carries into recipe details', (
    WidgetTester tester,
  ) async {
    final kitchenService = KitchenService()
      ..addPantryItem(Ingredient(name: 'Bread', quantity: 1, unit: 'slice'))
      ..addAllergy(Allergen(name: 'Egg'));

    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          kitchenService: kitchenService,
          recipeService: RecipeService(),
          favoriteService: FavoriteService(),
        ),
      ),
    );
    await tester.tap(find.text('Find'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('increaseFindServings')));
    await tester.tap(find.byKey(const Key('increaseFindServings')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('increaseFindServings')));
    await tester.pump();

    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Peanut Butter Toast'));
    await tester.pumpAndSettle();

    expect(find.text('3 servings'), findsOneWidget);
    expect(find.text('Bread — 6 slices'), findsOneWidget);
  });
}
