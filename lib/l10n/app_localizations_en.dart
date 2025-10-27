// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Shop Sphere';

  @override
  String get searchProducts => 'Search products...';

  @override
  String get listen => 'Listen';

  @override
  String get speechNotAvailable => 'Speech not available';

  @override
  String get add => 'add';

  @override
  String get iNeed => 'i need';

  @override
  String get iWantToBuy => 'i want to buy';

  @override
  String get browseProducts => 'Browse Products';

  @override
  String get products => 'Products';

  @override
  String productAdded(String productName) {
    return 'Product $productName added to cart';
  }

  @override
  String get home => 'Home';

  @override
  String get search => 'Search';

  @override
  String get categories => 'Categories';

  @override
  String get seeAll => 'See All';

  @override
  String get productDetails => 'Product Details';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get removeFromCart => 'Remove from Cart';

  @override
  String get cart => 'Cart';

  @override
  String get cartIsEmpty => 'Your cart is empty';

  @override
  String get total => 'Total';

  @override
  String get checkout => 'Checkout';

  @override
  String get confirmOrder => 'Confirm Order';

  @override
  String get shoppingList => 'Shopping List';

  @override
  String get addItem => 'Add Item';

  @override
  String get removeItem => 'Remove Item';

  @override
  String get itemPurchased => 'Purchased';

  @override
  String get noItems => 'No items in your shopping list';

  @override
  String get voiceCommands => 'Voice Commands';

  @override
  String get speakNow => 'Speak Now';

  @override
  String get listening => 'Listening...';

  @override
  String get voiceAddExample => 'Say: Add milk';

  @override
  String get voiceRemoveExample => 'Say: Remove eggs';

  @override
  String productRemoved(String productName) {
    return 'Product $productName removed from cart';
  }

  @override
  String get addFromRecipe => 'Add from Recipe';

  @override
  String get smartSuggestions => 'Smart Suggestions';

  @override
  String get seasonalItems => 'Seasonal Items';

  @override
  String get substitutes => 'Substitutes';

  @override
  String get frequentlyBoughtTogether => 'Frequently Bought Together';
}
