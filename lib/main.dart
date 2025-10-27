import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'l10n/app_localizations.dart';
import 'product_catalog_screen.dart';
import 'smart_suggestions.dart';
import 'product_model.dart';
import 'recipe_parser_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('en');

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopSphere',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF4CAF50),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
          secondary: const Color(0xFFFFC107),
          surface: const Color(0xFFF5F5F5),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        cardTheme: const CardThemeData(
          color: Color(0xFFFFFFFF),
          elevation: 4,
          shadowColor: Colors.black26,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme)
            .copyWith(
              bodyLarge: const TextStyle(color: Color(0xFF212121)),
              bodyMedium: const TextStyle(color: Color(0xFF757575)),
            ),
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      locale: _locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: HomePage(setLocale: setLocale),
    );
  }
}

class _CategoryView extends StatelessWidget {
  final Function(String?) onCategorySelected;
  final String? selectedCategory;
  final List<String> categories;

  const _CategoryView({
    required this.onCategorySelected,
    this.selectedCategory,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            "Categories",
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length + 1, // +1 for "All"
            itemBuilder: (context, index) {
              bool isAllCategory = index == 0;
              final category = isAllCategory ? 'All' : categories[index - 1];
              final isSelected = isAllCategory
                  ? selectedCategory == null
                  : selectedCategory == category;

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 4.0,
                  vertical: 8.0,
                ),
                child: ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      onCategorySelected(isAllCategory ? null : category);
                    }
                  },
                  selectedColor: Theme.of(context).primaryColor,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                  backgroundColor: Colors.grey[200],
                  shape: StadiumBorder(
                    side: BorderSide(
                      color: isSelected
                          ? Theme.of(context).primaryColor
                          : Colors.grey[400]!,
                    ),
                  ),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
          ),
        ),
      ],
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.setLocale});

  final void Function(Locale locale) setLocale;

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _lastWords = '';

  final List<Product> _shoppingList = [];

  List<Product> _filteredProducts = [];
  String? _selectedCategory;
  late final List<String> _categories;

  final TextEditingController _searchController = TextEditingController();

  final Map<String, String> _productCategories = {
    'milk': 'Dairy',
    'almond milk': 'Dairy',
    'oat milk': 'Dairy',
    'soy milk': 'Dairy',
    'bread': 'Bakery',
    'whole wheat bread': 'Bakery',
    'sourdough bread': 'Bakery',
    'eggs': 'Dairy',
    'butter': 'Dairy',
    'margarine': 'Dairy',
    'olive oil': 'Pantry',
    'cheese': 'Dairy',
    'strawberries': 'Produce',
    'blueberries': 'Produce',
    'watermelon': 'Produce',
    'corn on the cob': 'Produce',
    'water': 'Beverages',
    'oranges': 'Produce',
  };

  // It's better to move this data to a separate file or a service in a larger app.
  final Map<String, String> _productImages = {
    'milk':
        'https://images.unsplash.com/photo-1550583724-b2692b2ae389?q=80&w=800',
    'almond milk':
        'https://images.unsplash.com/photo-1600053436283-015041635b79?q=80&w=800',
    'oat milk':
        'https://images.unsplash.com/photo-1635436339213-964580345a29?q=80&w=800',
    'soy milk':
        'https://images.unsplash.com/photo-1629461506033-5302569fb091?q=80&w=800',
    'bread':
        'https://images.unsplash.com/photo-1509440159596-024908877212?q=80&w=800',
    'whole wheat bread':
        'https://images.unsplash.com/photo-1556909172-6592f24fd5af?q=80&w=800',
    'sourdough bread':
        'https://images.unsplash.com/photo-1533782536039-845680383bab?q=80&w=800',
    'eggs':
        'https://images.unsplash.com/photo-1587486913049-53c838190985?q=80&w=800',
    'butter':
        'https://images.unsplash.com/photo-1589985483783-1609596a7fab?q=80&w=800',
    'margarine':
        'https://images.unsplash.com/photo-1623931480948-9980ba439655?q=80&w=800',
    'olive oil':
        'https://images.unsplash.com/photo-1509307663763-e834c2da8b93?q=80&w=800',
    'cheese':
        'https://images.unsplash.com/photo-1589881133825-bbb3b9471b6c?q=80&w=800',
    'strawberries':
        'https://images.unsplash.com/photo-1587393855524-087f83d95c9f?q=80&w=800',
    'blueberries':
        'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?q=80&w=800',
    'watermelon':
        'https://images.unsplash.com/photo-1589984662646-e7b2e4962f18?q=80&w=800',
    'corn on the cob':
        'https://images.unsplash.com/photo-1598232609996-27c487553185?q=80&w=800',
    'water':
        'https://images.unsplash.com/photo-1523961131990-5ea7c61b2107?q=80&w=800',
    'oranges':
        'https://images.unsplash.com/photo-1547514701-42782101795e?q=80&w=800',
  };

  late final List<Product> _allAvailableProducts;

  @override
  void initState() {
    super.initState();
    _initSpeech();
    _categories = _productCategories.values.toSet().toList()..sort();

    _allAvailableProducts = _productCategories.entries.map((entry) {
      return Product(
        name: entry.key[0].toUpperCase() + entry.key.substring(1),
        description: 'A fine ${entry.key}',
        category: entry.value,
        imageUrl: _productImages[entry.key],
      );
    }).toList();

    _filteredProducts = _shoppingList;
    _searchController.addListener(_filterProducts);
  }

  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {});
  }

  void _startListening() async {
    await _speechToText.listen(
      onResult: _onSpeechResult,
      localeId: Localizations.localeOf(context).toLanguageTag(),
    );
    setState(() {});
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() {});
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _lastWords = result.recognizedWords;
      if (result.finalResult) {
        String command = _lastWords.toLowerCase();
        _searchController.text = _lastWords;
        _filterProducts();

        if (command.startsWith('${AppLocalizations.of(context)!.add} ') ||
            command.startsWith('${AppLocalizations.of(context)!.iNeed} ') ||
            command.startsWith(
              '${AppLocalizations.of(context)!.iWantToBuy} ',
            )) {
          _addItem(command);
        } else if (command.startsWith('remove ')) {
          _removeItem(command);
        } else {
          _addItem(command);
        }
      }
    });
  }

  void _addItem(String command) {
    String itemName = '';
    int quantity = 1;

    // Basic NLP to extract item and quantity
    RegExpMatch? match = RegExp(r'(\d+)\s+(.*)').firstMatch(command);
    if (match != null) {
      quantity = int.parse(match.group(1)!);
      itemName = match.group(2)!;
    } else {
      if (command.startsWith('${AppLocalizations.of(context)!.add} ')) {
        itemName = command.substring(
          AppLocalizations.of(context)!.add.length + 1,
        );
      } else if (command.startsWith(
        '${AppLocalizations.of(context)!.iNeed} ',
      )) {
        itemName = command.substring(
          AppLocalizations.of(context)!.iNeed.length + 1,
        );
      } else if (command.startsWith(
        '${AppLocalizations.of(context)!.iWantToBuy} ',
      )) {
        itemName = command.substring(
          AppLocalizations.of(context)!.iWantToBuy.length + 1,
        );
      } else {
        itemName = command;
      }
    }

    if (itemName.isNotEmpty) {
      _addProductToList(
        itemName,
        quantity: quantity,
        description: 'Added via voice',
      );
    }
  }

  void _removeItem(String command) {
    String item = command.substring(7);
    setState(() {
      _shoppingList.removeWhere(
        (product) => product.name.toLowerCase() == item.toLowerCase(),
      );
      _filterProducts();
    });
  }

  void _addProductToList(String name, {int quantity = 1, String? description}) {
    setState(() {
      final existingProductIndex = _shoppingList.indexWhere(
        (p) => p.name.toLowerCase() == name.toLowerCase(),
      );

      if (existingProductIndex != -1) {
        _shoppingList[existingProductIndex].quantity += quantity;
      } else {
        final category = _productCategories[name.toLowerCase()] ?? 'General';
        final desc = description ?? 'A fine $name';
        _shoppingList.add(
          Product(
            name: name[0].toUpperCase() + name.substring(1),
            description: desc,
            quantity: quantity,
            category: category,
            imageUrl: _productImages[name.toLowerCase()],
          ),
        );
      }
      _filterProducts();
    });
  }

  void _filterProducts() {
    String searchTerm = _searchController.text.toLowerCase();
    setState(() {
      _filteredProducts = _shoppingList.where((product) {
        final bool matchesSearch =
            searchTerm.isEmpty ||
            product.name.toLowerCase().contains(searchTerm) ||
            product.description.toLowerCase().contains(searchTerm) ||
            product.category.toLowerCase().contains(searchTerm);

        final bool matchesCategory =
            _selectedCategory == null ||
            product.category.toLowerCase() == _selectedCategory!.toLowerCase();

        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.appTitle),
        actions: [
          PopupMenuButton<Locale>(
            onSelected: (Locale locale) {
              widget.setLocale(locale);
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<Locale>>[
              const PopupMenuItem<Locale>(
                value: Locale('en'),
                child: Text('English'),
              ),
              const PopupMenuItem<Locale>(
                value: Locale('es'),
                child: Text('Español'),
              ),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.searchProducts,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductCatalogScreen(
                        allAvailableProducts: _allAvailableProducts,
                        onAddProduct: (product) {
                          _addProductToList(
                            product.name,
                            description: product.description,
                          );
                        },
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.grid_view_rounded),
                label: Text(
                  AppLocalizations.of(context)!.browseProducts,
                ), // This should now work
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: ElevatedButton.icon(
                onPressed: () async {
                  final List<String>? ingredients = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RecipeParserScreen(),
                    ),
                  );

                  if (ingredients != null && ingredients.isNotEmpty) {
                    for (final item in ingredients) {
                      _addProductToList(item, description: 'From recipe');
                    }
                    // Guard against using context after an async gap.
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${ingredients.length} ingredients added from recipe.',
                        ),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.receipt_long),
                label: Text(AppLocalizations.of(context)!.addFromRecipe),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Categories",
                  style: Theme.of(context).textTheme.titleLarge,
                ), // This was part of a Padding with two children
              ),
            ),
            _CategoryView(
              categories: _categories,
              onCategorySelected: (category) {
                setState(() {
                  _selectedCategory = category;
                  _filterProducts();
                });
              },
              selectedCategory: _selectedCategory,
            ),
            const Divider(),
            SizedBox(
              height: 400, // Give the list a constrained height
              child:
                  _filteredProducts.isEmpty && _searchController.text.isNotEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'No results for "${_searchController.text}" in your list.',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              icon: const Icon(Icons.add),
                              label: Text('Add "${_searchController.text}"'),
                              onPressed: () {
                                _addProductToList(_searchController.text);
                                _searchController.clear();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: _filteredProducts.length,
                      itemBuilder: (BuildContext context, int index) {
                        final product = _filteredProducts[index];
                        return Dismissible(
                          key: Key(
                            product.name + index.toString(),
                          ), // Unique key
                          onDismissed: (direction) {
                            setState(() {
                              _shoppingList.remove(product);
                              _filterProducts();
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.name} removed'),
                              ),
                            );
                          },
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          child: Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 5.0,
                            ),
                            child: CheckboxListTile(
                              title: Text(
                                product.name,
                                style: TextStyle(
                                  decoration: product.isPurchased
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              subtitle: Text(
                                '${product.description} - ${product.category}',
                              ),
                              value: product.isPurchased,
                              onChanged: (bool? value) {
                                setState(() {
                                  product.isPurchased = value!;
                                });
                              },
                              secondary: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        if (product.quantity > 1) {
                                          product.quantity--;
                                        } else {
                                          _shoppingList.remove(product);
                                          _filterProducts();
                                        }
                                      });
                                    },
                                  ),
                                  Text('${product.quantity}'),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline),
                                    onPressed: () {
                                      setState(() {
                                        product.quantity++;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            SmartSuggestions(
              shoppingList: _shoppingList,
              onSuggestionTapped: (String item) {
                _addProductToList(item, description: 'Added via suggestion');
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: !_speechEnabled
            ? null
            : (_speechToText.isNotListening ? _startListening : _stopListening),
        tooltip: _speechEnabled
            ? AppLocalizations.of(context)!.listening
            : AppLocalizations.of(context)!.speechNotAvailable,
        child: Icon(
          _speechToText.isListening ? Icons.mic : Icons.mic_off,
          color: _speechEnabled ? Colors.white : Colors.grey[300],
        ),
      ),
    );
  }
}
