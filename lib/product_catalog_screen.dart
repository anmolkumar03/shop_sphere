import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'product_model.dart';
import 'l10n/app_localizations.dart';

class ProductCatalogScreen extends StatefulWidget {
  final List<Product> allAvailableProducts;
  final Function(Product) onAddProduct;

  const ProductCatalogScreen({
    super.key,
    required this.allAvailableProducts,
    required this.onAddProduct,
  });

  @override
  State<ProductCatalogScreen> createState() => _ProductCatalogScreenState();
}

class _ProductCatalogScreenState extends State<ProductCatalogScreen> {
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  final TextEditingController _searchController = TextEditingController();
  List<Product> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    _initSpeech();
    _filteredProducts = widget.allAvailableProducts;
    _searchController.addListener(_filterProducts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _speechToText.stop();
    super.dispose();
  }

  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {});
  }

  void _startListening() async {
    await _speechToText.listen(
        onResult: _onSpeechResult,
        localeId: Localizations.localeOf(context).toLanguageTag());
    setState(() {});
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() {});
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _searchController.text = result.recognizedWords;
      if (result.finalResult) {
        _handleVoiceCommand(result.recognizedWords.toLowerCase());
      }
    });
  }

  void _handleVoiceCommand(String command) {
    final localizations = AppLocalizations.of(context)!;
    String itemToAdd = '';

    if (command.startsWith('${localizations.add} ')) {
      itemToAdd = command.substring(localizations.add.length + 1);
    } else if (command.startsWith('${localizations.iNeed} ')) {
      itemToAdd = command.substring(localizations.iNeed.length + 1);
    } else if (command.startsWith('${localizations.iWantToBuy} ')) {
      itemToAdd = command.substring(localizations.iWantToBuy.length + 1);
    }

    if (itemToAdd.isNotEmpty) {
      final product = widget.allAvailableProducts.firstWhere(
        (p) => p.name.toLowerCase() == itemToAdd,
        orElse: () => Product(name: '', description: '', category: ''),
      );

      if (product.name.isNotEmpty) {
        widget.onAddProduct(product);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizations.productAdded(product.name))),
        );
        _searchController.clear();
      }
    }
  }

  void _filterProducts() {
    String searchTerm = _searchController.text.toLowerCase();
    setState(() {
      _filteredProducts = widget.allAvailableProducts
          .where((product) =>
              product.name.toLowerCase().contains(searchTerm) ||
              product.category.toLowerCase().contains(searchTerm))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.products),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: localizations.searchProducts,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: Icon(
                    _speechToText.isListening ? Icons.mic : Icons.mic_off,
                    color: _speechEnabled ? Colors.blue : Colors.grey,
                  ),
                  onPressed: !_speechEnabled
                      ? null
                      : (_speechToText.isNotListening
                          ? _startListening
                          : _stopListening),
                ),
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
      body: GridView.builder(
        padding: const EdgeInsets.all(10.0),
        itemCount: _filteredProducts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          final product = _filteredProducts[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                widget.onAddProduct(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(localizations.productAdded(product.name))),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: product.imageUrl != null && product.imageUrl!.isNotEmpty
                        ? Ink.image(
                            image: NetworkImage(product.imageUrl!), fit: BoxFit.cover,
                          )
                        : const Center(
                            child: Icon(Icons.image_not_supported,
                                size: 50, color: Colors.grey)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(product.name,
                        style: Theme.of(context).textTheme.titleMedium),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(product.category,
                        style: Theme.of(context).textTheme.bodySmall),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}