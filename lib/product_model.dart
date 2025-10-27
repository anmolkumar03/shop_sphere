class Product {
  final String name;
  final String description;
  int quantity;
  final String category;
  bool isPurchased;
  final String? imageUrl;

  Product({
    required this.name,
    required this.description,
    this.quantity = 1,
    required this.category,
    this.isPurchased = false,
    this.imageUrl,
  });

  // Convert a Product object into a Map object
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'quantity': quantity,
      'category': category,
      'isPurchased': isPurchased,
      'imageUrl': imageUrl,
    };
  }

  // Create a Product object from a Map object
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      name: map['name'],
      description: map['description'],
      quantity: map['quantity'],
      category: map['category'],
      isPurchased: map['isPurchased'] ?? false,
      imageUrl: map['imageUrl'],
    );
  }
}