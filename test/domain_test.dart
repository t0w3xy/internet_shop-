import 'package:internet_shop/internet_shop.dart';
import 'package:test/test.dart';

void main() {
  group('Тесты моделей домена', () {
    test('User toMap / fromMap', () {
      final user = User(
        id: '1',
        email: 'test@example.com',
        username: 'tester',
        roleId: '2',
      );
      
      final map = user.toMap();
      final restored = User.fromMap(map);
      
      expect(restored.id, user.id);
      expect(restored.email, user.email);
      expect(restored.username, user.username);
      expect(restored.roleId, user.roleId);
    });

    test('Product toMap / fromMap', () {
      final product = Product(
        id: 'p1',
        name: 'iPhone 15',
        price: 999.99,
        stockQuantity: 10,
        categoryId: 'cat1',
        description: 'Новый iPhone',
      );
      
      final map = product.toMap();
      final restored = Product.fromMap(map);
      
      expect(restored.id, product.id);
      expect(restored.name, product.name);
      expect(restored.price, product.price);
      expect(restored.stockQuantity, product.stockQuantity);
      expect(restored.categoryId, product.categoryId);
    });

    test('Category toMap / fromMap', () {
      final category = Category(
        id: 'cat1',
        name: 'Смартфоны',
        parentCategoryId: null,
      );
      
      final map = category.toMap();
      final restored = Category.fromMap(map);
      
      expect(restored.id, category.id);
      expect(restored.name, category.name);
      expect(restored.parentCategoryId, category.parentCategoryId);
    });

    test('Role toMap / fromMap', () {
      final role = Role(
        id: '1',
        name: 'admin',
        description: 'Администратор',
      );
      
      final map = role.toMap();
      final restored = Role.fromMap(map);
      
      expect(restored.id, role.id);
      expect(restored.name, role.name);
      expect(restored.description, role.description);
    });

    test('Review toMap / fromMap', () {
      final now = DateTime.now();
      final review = Review(
        id: 'r1',
        productId: 'p1',
        userId: 'u1',
        rating: 5,
        comment: 'Отлично!',
        createdAt: now,
      );
      
      final map = review.toMap();
      final restored = Review.fromMap(map);
      
      expect(restored.id, review.id);
      expect(restored.productId, review.productId);
      expect(restored.userId, review.userId);
      expect(restored.rating, review.rating);
      expect(restored.comment, review.comment);
      expect(restored.createdAt.toIso8601String(), now.toIso8601String());
    });
  });
}