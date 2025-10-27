import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Shop Sphere'**
  String get appTitle;

  /// Hint text for the product search bar
  ///
  /// In en, this message translates to:
  /// **'Search products...'**
  String get searchProducts;

  /// Tooltip for the listen button
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// Tooltip for the listen button when speech is not available
  ///
  /// In en, this message translates to:
  /// **'Speech not available'**
  String get speechNotAvailable;

  /// Keyword to add an item by voice
  ///
  /// In en, this message translates to:
  /// **'add'**
  String get add;

  /// Keyword to add an item by voice
  ///
  /// In en, this message translates to:
  /// **'i need'**
  String get iNeed;

  /// Keyword to add an item by voice
  ///
  /// In en, this message translates to:
  /// **'i want to buy'**
  String get iWantToBuy;

  /// Label for the browse products button
  ///
  /// In en, this message translates to:
  /// **'Browse Products'**
  String get browseProducts;

  /// Title for the products screen
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// Message shown when a product is added to the cart
  ///
  /// In en, this message translates to:
  /// **'Product {productName} added to cart'**
  String productAdded(String productName);

  /// Label for the home screen
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Label for search action
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Header for the categories section
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// Button to see all items in a list
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// Title for the product details screen
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetails;

  /// Button to add a product to the shopping cart
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// Button to remove a product from the shopping cart
  ///
  /// In en, this message translates to:
  /// **'Remove from Cart'**
  String get removeFromCart;

  /// Title for the shopping cart screen
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// Message shown when the shopping cart has no items
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartIsEmpty;

  /// Label for the total price in the cart
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// Button to proceed to checkout
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// Button to confirm an order
  ///
  /// In en, this message translates to:
  /// **'Confirm Order'**
  String get confirmOrder;

  /// Title for the shopping list screen
  ///
  /// In en, this message translates to:
  /// **'Shopping List'**
  String get shoppingList;

  /// Button or action to add an item to the list
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get addItem;

  /// Button or action to remove an item from the list
  ///
  /// In en, this message translates to:
  /// **'Remove Item'**
  String get removeItem;

  /// Status label for a purchased item
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get itemPurchased;

  /// Message shown when the shopping list is empty
  ///
  /// In en, this message translates to:
  /// **'No items in your shopping list'**
  String get noItems;

  /// Title for the voice commands help section
  ///
  /// In en, this message translates to:
  /// **'Voice Commands'**
  String get voiceCommands;

  /// Instruction to the user to start speaking
  ///
  /// In en, this message translates to:
  /// **'Speak Now'**
  String get speakNow;

  /// Status text shown when the app is listening for voice input
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get listening;

  /// Example usage for adding an item via voice
  ///
  /// In en, this message translates to:
  /// **'Say: Add milk'**
  String get voiceAddExample;

  /// Example usage for removing an item via voice
  ///
  /// In en, this message translates to:
  /// **'Say: Remove eggs'**
  String get voiceRemoveExample;

  /// Shown when a product is removed from the cart
  ///
  /// In en, this message translates to:
  /// **'Product {productName} removed from cart'**
  String productRemoved(String productName);

  /// Button to add items from a recipe
  ///
  /// In en, this message translates to:
  /// **'Add from Recipe'**
  String get addFromRecipe;

  /// Title for the smart suggestions section
  ///
  /// In en, this message translates to:
  /// **'Smart Suggestions'**
  String get smartSuggestions;

  /// Header for seasonal items suggestions
  ///
  /// In en, this message translates to:
  /// **'Seasonal Items'**
  String get seasonalItems;

  /// Header for substitute items suggestions
  ///
  /// In en, this message translates to:
  /// **'Substitutes'**
  String get substitutes;

  /// Header for frequently bought together suggestions
  ///
  /// In en, this message translates to:
  /// **'Frequently Bought Together'**
  String get frequentlyBoughtTogether;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
