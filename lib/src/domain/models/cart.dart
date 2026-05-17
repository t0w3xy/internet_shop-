class CartItem {
  final String productId;
  final int quantity;

  const CartItem({
    required this.productId,
    required this.quantity,
  });

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'quantity': quantity,
  };

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      productId: map['productId'] as String,
      quantity: map['quantity'] as int,
    );
  }
}

class Cart {
  final String userId;
  final List<CartItem> items;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Cart({
    required this.userId,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'items': items.map((e) => e.toMap()).toList(),
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      userId: map['userId'] as String,
      items: (map['items'] as List)
          .map((e) => CartItem.fromMap(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }
}