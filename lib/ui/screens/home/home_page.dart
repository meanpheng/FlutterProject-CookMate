
import 'package:flutter/material.dart';

import '../../../model/recipe.dart';
import '../../../service/favorite_service.dart';
import '../../../service/kitchen_service.dart';
import '../../../service/recipe_service.dart';
import '../find/find_page.dart';
import '../recipe_detail/recipe_detail_page.dart';

class HomePage extends StatefulWidget {
  final KitchenService kitchenService;
  final RecipeService recipeService;
  final FavoriteService favoriteService;

  const HomePage({
    super.key,
    required this.kitchenService,
    required this.recipeService,
    required this.favoriteService,
  });

  @override
  State<HomePage> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  int _selectedTabIndex = 0;
  MealType? _selectedMealType;
// 
  String getTimeGreeting() {
    int hour = DateTime.now().hour; // yok the current moung pi devices

    if (hour >= 5 && hour < 12) {
      return 'Good morning!';
    } else if (hour >= 12 && hour < 17) {
      return 'Good afternoon!';
    } else {
      return 'Good evening!';
    }
  }
   //get all save recipes and puts them into a list
  List<Recipe> getSavedRecipes() {
    List<Recipe> recipes = [];

    for (var favorite in widget.favoriteService.getFavorites()) {
      recipes.add(favorite.recipe);
    }

    return recipes;
  }
   //filtes recipea based on the selected meal time
  List<Recipe> getSelectedRecipes() {
    if (_selectedMealType == null) {
      return widget.recipeService.getAllRecipes(); // return recipe tangors
    } else {
      return widget.recipeService
          .getRecipesByMealType(_selectedMealType!); //return recipe del trov with  selected meal type
    }
  }
   //SSAVE OR RMOVES RRECIPES FROM FAVORITE
  void _toggleFavorite(Recipe recipe) {
    setState(() {
      if (widget.favoriteService.isFavorite(recipe)) {
        widget.favoriteService.removeFavorite(recipe.name);
      } else {
        widget.favoriteService.addFavorite(recipe);
      }
    });
  }

  void _openRecipe(Recipe recipe) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          return RecipeDetailPage(recipe: recipe);
        },
      ),
    );
  }

  void _selectTab(int index) { //CHang the selected navigation tab
    setState(() {
      _selectedTabIndex = index;
    });
  }

@override //create user interface
Widget build(BuildContext context) {
  return Scaffold(
    appBar: _selectedTabIndex == 1
        ? null
        : AppBar(
            title: const Text('CookMate'),
          ),

    body: _selectedTabIndex == 0
        ? _buildCookTab()
        : _selectedTabIndex == 1
            ? FindPage(
                kitchenService: widget.kitchenService,
                recipeService: widget.recipeService,
                favoriteService: widget.favoriteService,
              )
            : _buildSavedTab(),

    bottomNavigationBar: NavigationBar(
      selectedIndex: _selectedTabIndex,
      onDestinationSelected: _selectTab, //calls _selectTab when the user selects a tab

      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.restaurant_menu_outlined),
          selectedIcon: Icon(Icons.restaurant_menu),
          label: 'Cook',
        ),
        NavigationDestination(
          icon: Icon(Icons.search),
          label: 'Find',
        ),
        NavigationDestination(
          icon: Icon(Icons.bookmark_border),
          selectedIcon: Icon(Icons.bookmark),
          label: 'Saved',
        ),
      ],
    ),
  );
}
//CookTab pag
  Widget _buildCookTab() {
    List<Recipe> recipes = getSelectedRecipes();//tbong get recipe based on select meal type

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          getTimeGreeting(),
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold
          )
        ),

        const SizedBox(height: 8),

        Text(
          'Here are some recipes recommended for you.',
          style: const TextStyle(fontSize: 14)
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,//the filter can scrolll left right
            children: [
              _mealFilterChip('All', null),
              _mealFilterChip('Morning', MealType.morning),
              _mealFilterChip('Afternoon', MealType.afternoon),
              _mealFilterChip('Evening', MealType.evening),
            ],
          ),
        ),

        const SizedBox(height: 20),

       Text(
        'Recommended recipes',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

        const SizedBox(height: 12),

        for (var recipe in recipes)//loop for display one recipe card for every recipe in the list
          _recipeCard(recipe),
      ],
    );
  }
 //creaet the meal filter button
  Widget _mealFilterChip(String label, MealType? mealType) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _selectedMealType == mealType,

        onSelected: (selected) {
          setState(() {
            _selectedMealType = mealType;
          });
        },
      ),
    );
  }
  //save page
  Widget _buildSavedTab() {
    List<Recipe> recipes = getSavedRecipes();

    if (recipes.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.bookmark_border,
                size: 48,
              ),

              const SizedBox(height: 12),

              Text(
                'No saved recipes yet',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 8),

              const Text(
                'Save a recipe with the bookmark icon to find it here.',
              ),
            ],
          ),
        ),
      );
    }
    
    return ListView( //dispaly the saved recipe title and all saved recipe card
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Saved recipes',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        for (var recipe in recipes)
          _recipeCard(recipe),
      ],
    );
  }

  Widget _recipeCard(Recipe recipe) { //check whether the recipe is saved
  bool isFavorite =
      widget.favoriteService.isFavorite(recipe);

  String mealLabel = '';

  if (recipe.mealtype == MealType.morning) {
    mealLabel = 'Morning';
  } else if (recipe.mealtype == MealType.afternoon) {
    mealLabel = 'Afternoon';
  } else if (recipe.mealtype == MealType.evening) {
    mealLabel = 'Evening';
  }

  return Card(
    margin: const EdgeInsets.only(bottom: 12),

    child: Padding(// space inside the card
      padding: const EdgeInsets.all(16), 

      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor:
                Colors.green.shade100,

            child: Icon(
              Icons.restaurant,
              color: Colors.green
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                  )
                ),

                const SizedBox(height: 4),

                Text(
                   recipe.description,
                 ),

                const SizedBox(height: 8),

                Text(
                  '$mealLabel · ${recipe.cookingTimeMinute} min',
                ),

                const SizedBox(height: 8),

                ElevatedButton(
                  onPressed: () {
                    _openRecipe(recipe);
                  },
                  child: const Text('View Recipe'),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              _toggleFavorite(recipe);
            },
            icon: Icon(
              isFavorite
                  ? Icons.bookmark //if saevd show a filled bookmark
                  : Icons.bookmark_border, //if not show an empty bookmark 
                                            //when i click save or remove the recipe
            ),
          ),
        ],
      ),
    ),
  );
}
}
