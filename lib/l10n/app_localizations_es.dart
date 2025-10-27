// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Shop Sphere';

  @override
  String get searchProducts => 'Buscar productos...';

  @override
  String get listen => 'Escuchar';

  @override
  String get speechNotAvailable => 'Voz no disponible';

  @override
  String get add => 'agregar';

  @override
  String get iNeed => 'necesito';

  @override
  String get iWantToBuy => 'quiero comprar';

  @override
  String get browseProducts => 'Explorar Productos';

  @override
  String get products => 'Productos';

  @override
  String productAdded(String productName) {
    return 'Producto $productName añadido al carrito';
  }

  @override
  String get home => 'Inicio';

  @override
  String get search => 'Buscar';

  @override
  String get categories => 'Categorías';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get productDetails => 'Detalles del Producto';

  @override
  String get addToCart => 'Añadir al carrito';

  @override
  String get removeFromCart => 'Quitar del carrito';

  @override
  String get cart => 'Carrito';

  @override
  String get cartIsEmpty => 'Tu carrito está vacío';

  @override
  String get total => 'Total';

  @override
  String get checkout => 'Pagar';

  @override
  String get confirmOrder => 'Confirmar Pedido';

  @override
  String get shoppingList => 'Lista de Compras';

  @override
  String get addItem => 'Añadir Artículo';

  @override
  String get removeItem => 'Quitar Artículo';

  @override
  String get itemPurchased => 'Comprado';

  @override
  String get noItems => 'No hay artículos en tu lista de compras';

  @override
  String get voiceCommands => 'Comandos de Voz';

  @override
  String get speakNow => 'Habla ahora';

  @override
  String get listening => 'Escuchando...';

  @override
  String get voiceAddExample => 'Di: Añadir leche';

  @override
  String get voiceRemoveExample => 'Di: Quitar huevos';

  @override
  String productRemoved(String productName) {
    return 'Producto $productName quitado del carrito';
  }

  @override
  String get addFromRecipe => 'Añadir desde Receta';

  @override
  String get smartSuggestions => 'Sugerencias Inteligentes';

  @override
  String get seasonalItems => 'Artículos de Temporada';

  @override
  String get substitutes => 'Sustitutos';

  @override
  String get frequentlyBoughtTogether => 'Comprados Juntos Frecuentemente';
}
