import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';

class RecipeParserScreen extends StatefulWidget {
  const RecipeParserScreen({super.key});

  @override
  State<RecipeParserScreen> createState() => _RecipeParserScreenState();
}

class _RecipeParserScreenState extends State<RecipeParserScreen> {
  final TextEditingController _recipeController = TextEditingController();

  /// A simple parsing logic to extract potential ingredients.
  /// This uses regular expressions to find lines that look like ingredient lists.
  /// It's a starting point and can be enhanced with more sophisticated NLP.
  List<String> _parseIngredients(String text) {
    final ingredients = <String>[];
    // This regex looks for lines starting with a digit, a fraction character, or a bullet.
    final potentialIngredientLines = RegExp(
      r'^(?:\d|½|¼|¾|⅛|⅓|⅔|•|\*|-)\s?.*',
      multiLine: true,
      caseSensitive: false,
    );

    potentialIngredientLines.allMatches(text).forEach((match) {
      String line = match.group(0)!.trim();

      // Basic cleanup: remove quantities, units, and other noise to get the item name.
      // This is a simplified approach.
      String itemName = line
          .replaceAll(RegExp(r'^[\d\s/½¼¾⅛⅓⅔•*-]+'), '') // Remove leading numbers, bullets, etc.
          .replaceAll(RegExp(r'\b(cup|gram|kg|oz|lb|tbsp|tsp|clove|pinch)s?\b', caseSensitive: false), '') // Remove units
          .replaceAll(RegExp(r'\(.*\)'), '') // Remove text in parentheses
          .replaceAll(RegExp(r'of\s|to taste|chopped|diced|minced|sliced'), '') // Remove common instructions
          .trim();

      // Remove any extra commas or periods at the end
      itemName = itemName.replaceAll(RegExp(r'[,.]+$'), '').trim();

      if (itemName.isNotEmpty) {
        ingredients.add(itemName);
      }
    });

    return ingredients.toSet().toList(); // Return unique ingredients
  }

  void _processRecipe() {
    final ingredients = _parseIngredients(_recipeController.text);
    Navigator.pop(context, ingredients);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.addFromRecipe),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: TextField(
                controller: _recipeController,
                maxLines: null, // Allows for multiline input
                expands: true,
                decoration: const InputDecoration(
                  hintText: 'Paste your recipe here...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(onPressed: _processRecipe, icon: const Icon(Icons.playlist_add_check), label: const Text('Add Ingredients to List'), style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50))),
          ],
        ),
      ),
    );
  }
}