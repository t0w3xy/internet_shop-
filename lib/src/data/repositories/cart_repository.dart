import 'dart:convert';
import '../../domain/models/cart.dart';
import '../shop_database.dart';

class CartRepository {
  final ShopDatabase _db;

  CartRepository(this._db);

  void save(Cart cart) {
    final itemsJson = jsonEncode(cart.items.map((e) => e.toMap()).toList());
    _db.db.execute(
      'INSERT OR REPLACE INTO carts(userId, itemsJson, createdAt, updatedAt) VALUES(?, ?, ?, ?)',
      [cart.userId, itemsJson, cart.createdAt.toIso8601String(), cart.updatedAt.toIso8601String()],
    );
  }

  Cart? getByUserId(String userId) {
    final rows = _db.db.select('SELECT * FROM carts WHERE userId = ?', [userId]);
    if (rows.isEmpty) return null;
    
    final row = rows.first;
    final itemsList = jsonDecode(row['itemsJson'] as String) as List;
    final items = itemsList.map((e) => CartItem.fromMap(e as Map<String, dynamic>)).toList();
    
    return Cart(
      userId: row['userId'] as String,
      items: items,
      createdAt: DateTime.parse(row['createdAt'] as String),
      updatedAt: DateTime.parse(row['updatedAt'] as String),
    );
  }

  void delete(String userId) {
    _db.db.execute('DELETE FROM carts WHERE userId = ?', [userId]);
  }

  void clearCart(String userId) {
    final cart = getByUserId(userId);
    if (cart != null) {
      final emptyCart = Cart(
        userId: userId,
        items: [],
        createdAt: cart.createdAt,
        updatedAt: DateTime.now(),
      );
      save(emptyCart);
    }
  }

  void addItem(String userId, String productId, int quantity) {
    Cart? cart = getByUserId(userId);
    
    if (cart == null) {
      // Создаём новую корзину
      cart = Cart(
        userId: userId,
        items: [CartItem(productId: productId, quantity: quantity)],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    } else {
      // Обновляем существующую
      final existingIndex = cart.items.indexWhere((item) => item.productId == productId);
      List<CartItem> newItems = List.from(cart.items);
      
      if (existingIndex >= 0) {
        final existing = newItems[existingIndex];
        newItems[existingIndex] = CartItem(
          productId: existing.productId,
          quantity: existing.quantity + quantity,
        );
      } else {
        newItems.add(CartItem(productId: productId, quantity: quantity));
      }
      
      cart = Cart(
        userId: userId,
        items: newItems,
        createdAt: cart.createdAt,
        updatedAt: DateTime.now(),
      );
    }
    
    save(cart);
  }

  void removeItem(String userId, String productId) {
    final cart = getByUserId(userId);
    if (cart == null) return;
    
    final newItems = cart.items.where((item) => item.productId != productId).toList();
    
    final updatedCart = Cart(
      userId: userId,
      items: newItems,
      createdAt: cart.createdAt,
      updatedAt: DateTime.now(),
    );
    
    save(updatedCart);
  }

  void updateQuantity(String userId, String productId, int newQuantity) {
    final cart = getByUserId(userId);
    if (cart == null) return;
    
    final existingIndex = cart.items.indexWhere((item) => item.productId == productId);
    if (existingIndex >= 0) {
      List<CartItem> newItems = List.from(cart.items);
      
      if (newQuantity <= 0) {
        newItems.removeAt(existingIndex);
      } else {
        newItems[existingIndex] = CartItem(productId: productId, quantity: newQuantity);
      }
      
      final updatedCart = Cart(
        userId: userId,
        items: newItems,
        createdAt: cart.createdAt,
        updatedAt: DateTime.now(),
      );
      
      save(updatedCart);
    }
  }
}