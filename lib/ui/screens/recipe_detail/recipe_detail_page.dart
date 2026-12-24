
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../model/recipe.dart';

class RecipeDetailPage extends StatefulWidget {
  final Recipe recipe;
  final int? initialServings;

  const RecipeDetailPage({
    super.key,
    required this.recipe,
    this.initialServings,
  });

  @override
  State<RecipeDetailPage> createState() {
    return _RecipeDetailPageState();
  }
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  final TextEditingController _servingsController =
      TextEditingController();

  int _servings = 1;
  String? _servingsError;

  int get _baseServings {
    if (widget.recipe.servings > 0) {
      return widget.recipe.servings;
    } else {
      return 1;
    }
  }

  // SET INITIAL SERVINGS

  @override
  void initState() {
    super.initState();

    final initialServings = widget.initialServings;

    if (initialServings != null && initialServings > 0) {
      _servings = initialServings;
    } else {
      _servings = _baseServings;
    }

    _servingsController.text = '$_servings';
  }

  // UPDATE SERVINGS

  void _updateServings(String value) {
    int? servings = int.tryParse(value);

    setState(() {
      if (servings == null || servings < 1) {
        _servingsError = 'Enter at least 1 person';
      } else {
        _servings = servings;
        _servingsError = null;
      }
    });
  }

  // INCREASE OR DECREASE SERVINGS

  void _adjustServings(int change) {
    final servings = _servings + change;

    if (servings < 1) return;

    setState(() {
      _servings = servings;
      _servingsError = null;

      _servingsController.text = '$servings';
    });
  }

  // FORMAT INGREDIENT QUANTITY

  String _formatQuantity(double quantity) {
    if (quantity == quantity.truncateToDouble()) {
      return quantity.toInt().toString();
    }

    return quantity.toStringAsFixed(2);
  }

  // CLEAN UP CONTROLLER

  @override
  void dispose() {
    _servingsController.dispose();
    super.dispose();
  }

  // BUILD PAGE

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // RECIPE DESCRIPTION

          Text(
            recipe.description,
            style: const TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 16),

          // COOKING TIME AND SERVINGS

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Icon(Icons.schedule),
                        const SizedBox(height: 8),
                        const Text('Cooking time'),
                        Text(
                          '${recipe.cookingTimeMinute} min',
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Column(
                      children: [
                        const Icon(Icons.people_outline),
                        const SizedBox(height: 8),
                        const Text('Servings'),
                        Text(
                          _servings == 1
                              ? '1 serving'
                              : '$_servings servings',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // NUMBER OF PEOPLE

          Row(
            children: [
              IconButton(
                key: const Key('decreaseServings'),
                onPressed: _servings > 1
                    ? () {
                        _adjustServings(-1);
                      }
                    : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),

              Expanded(
                child: TextField(
                  key: const Key('servingsInput'),
                  controller: _servingsController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,

                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],

                  onChanged: _updateServings,

                  decoration: InputDecoration(
                    labelText: 'People to serve',
                    errorText: _servingsError,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),

              IconButton(
                key: const Key('increaseServings'),
                onPressed: () {
                  _adjustServings(1);
                },
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // INGREDIENTS TITLE

          Text(
            'Ingredients',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // SHOW INGREDIENTS

          for (var ingredient in recipe.ingredients)
            ListTile(
              contentPadding: const EdgeInsets.all(0),
              leading: const Icon(
                Icons.circle,
                size: 10,
              ),
              title: Text(
                '${ingredient.name} — '
                '${_formatQuantity(
                  ingredient.quantity * _servings / _baseServings,
                )} ${ingredient.unit}',
              ),
            ),

          const SizedBox(height: 20),

          // INSTRUCTIONS TITLE

          Text(
            'Instructions',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // SHOW INSTRUCTIONS

          for (int i = 0; i < recipe.instructure.length; i++)
            ListTile(
              contentPadding: const EdgeInsets.all(0),
              leading: CircleAvatar(
                radius: 16,
                child: Text('${i + 1}'),
              ),
              title: Text(recipe.instructure[i]),
            ),
        ],
      ),
    );
  }
}
