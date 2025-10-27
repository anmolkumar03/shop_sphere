import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'product_model.dart';

class Suggestion {
  final String title;
  final String itemToAdd;
  final IconData icon;

  Suggestion({required this.title, required this.itemToAdd, required this.icon});

  @override
  bool operator ==(Object other) => other is Suggestion && other.itemToAdd == itemToAdd;

  @override
  int get hashCode => itemToAdd.hashCode;
}

class SmartSuggestions extends StatefulWidget {
  final List<Product> shoppingList;
  final Function(String) onSuggestionTapped;

  const SmartSuggestions({
    super.key,
    required this.shoppingList,
    required this.onSuggestionTapped,
  });

  @override
  State<SmartSuggestions> createState() => _SmartSuggestionsState();
}

class _SmartSuggestionsState extends State<SmartSuggestions> {
  // --- Mock data for more advanced suggestions ---
  // In a real app, this would come from a recommendation engine/service
  final Map<String, List<String>> _frequentlyBoughtTogether = {
    'bread': ['butter', 'jam'],
    'eggs': ['bacon', 'cheese'],
  };

  final Map<String, List<String>> _substitutes = {
    'milk': ['almond milk', 'oat milk', 'soy milk'],
    'bread': ['whole wheat bread', 'sourdough bread'],
    'butter': ['margarine', 'olive oil'],
  };

  final List<String> _seasonalItems = [
    'strawberries',
    'blueberries',
    'watermelon',
    'corn on the cob',
  ];

  List<Suggestion> _getSeasonalSuggestions() {
    final suggestions = <Suggestion>[];
    for (var item in _seasonalItems) {
      if (!widget.shoppingList.any((product) => product.name.toLowerCase() == item)) {
        suggestions.add(Suggestion(
          title: 'Try seasonal: $item',
          itemToAdd: item,
          icon: Icons.eco,
        ));
      }
    }
    return suggestions;
  }

  List<Suggestion> _getSubstituteSuggestions() {
    final suggestions = <Suggestion>[];
    for (var product in widget.shoppingList) {
      String productName = product.name.toLowerCase();
      if (_substitutes.containsKey(productName)) {
        for (var substitute in _substitutes[productName]!) {
          if (!widget.shoppingList.any((p) => p.name.toLowerCase() == substitute)) {
            suggestions.add(Suggestion(
              title: 'Try $substitute instead of $productName',
              itemToAdd: substitute,
              icon: Icons.swap_horiz,
            ));
          }
        }
      }
    }
    return suggestions;
  }

  List<Suggestion> _getFrequentlyBoughtTogetherSuggestions() {
    final suggestions = <Suggestion>[];
    final currentItemNames = widget.shoppingList.map((p) => p.name.toLowerCase()).toSet();

    for (var item in currentItemNames) {
      if (_frequentlyBoughtTogether.containsKey(item)) {
        for (var complementaryItem in _frequentlyBoughtTogether[item]!) {
          if (!currentItemNames.contains(complementaryItem)) {
            suggestions.add(Suggestion(
              title: 'Goes well with $item', // This title is dynamic and not localized for now
              itemToAdd: complementaryItem,
              icon: Icons.add_shopping_cart,
            ));
          }
        }
      }
    }
    // Return a unique list of suggestions
    return suggestions.toSet().toList(); // toSet uses == and hashCode
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final seasonalSuggestions = _getSeasonalSuggestions();
    final substituteSuggestions = _getSubstituteSuggestions();
    final frequentlyBoughtTogetherSuggestions = _getFrequentlyBoughtTogetherSuggestions();

    if (seasonalSuggestions.isEmpty && substituteSuggestions.isEmpty && frequentlyBoughtTogetherSuggestions.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Theme.of(context).primaryColor.withAlpha(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.smartSuggestions,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).primaryColorDark),
          ),
          const SizedBox(height: 8.0),
          if (seasonalSuggestions.isNotEmpty)
            _buildSuggestionSection(localizations.seasonalItems, seasonalSuggestions),
          if (substituteSuggestions.isNotEmpty)
            _buildSuggestionSection(localizations.substitutes, substituteSuggestions),
          if (frequentlyBoughtTogetherSuggestions.isNotEmpty)
            _buildSuggestionSection(localizations.frequentlyBoughtTogether, frequentlyBoughtTogetherSuggestions),
        ],
      ),
    );
  }

  Widget _buildSuggestionSection(String title, List<Suggestion> suggestions) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: suggestions.length,
            itemBuilder: (context, index) {
              final suggestion = suggestions[index];
              return GestureDetector(
                onTap: () => widget.onSuggestionTapped(suggestion.itemToAdd),
                child: Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Row(
                      children: [
                        Icon(suggestion.icon, color: Theme.of(context).primaryColor, size: 20),
                        const SizedBox(width: 8),
                        Text(suggestion.itemToAdd),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
