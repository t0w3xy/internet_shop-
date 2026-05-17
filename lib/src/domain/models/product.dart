class Product {
  final String id;
  final String name;
  final double price;
  final int stockQuantity;
  final String categoryId;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stockQuantity,
    required this.categoryId,
    required this.description,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'price': price,
    'stockQuantity': stockQuantity,
    'categoryId': categoryId,
    'description': description,
  };

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      stockQuantity: map['stockQuantity'] as int,
      categoryId: map['categoryId'] as String,
      description: map['description'] as String,
    );
  }
}