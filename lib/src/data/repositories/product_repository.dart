import '../../domain/models/product.dart';
import '../shop_database.dart';

class ProductRepository {
  final ShopDatabase _db;

  ProductRepository(this._db);

  void create(Product product) {
    _db.db.execute(
      'INSERT INTO products(id, name, price, stockQuantity, categoryId, description) VALUES(?, ?, ?, ?, ?, ?)',
      [product.id, product.name, product.price, product.stockQuantity, product.categoryId, product.description],
    );
  }

  List<Product> getAll() {
    final rows = _db.db.select('SELECT * FROM products');
    return rows.map((row) => Product.fromMap(row)).toList();
  }

  Product? getById(String id) {
    final rows = _db.db.select('SELECT * FROM products WHERE id = ?', [id]);
    return rows.isNotEmpty ? Product.fromMap(rows.first) : null;
  }

  void update(Product product) {
    _db.db.execute(
      'UPDATE products SET name = ?, price = ?, stockQuantity = ?, categoryId = ?, description = ? WHERE id = ?',
      [product.name, product.price, product.stockQuantity, product.categoryId, product.description, product.id],
    );
  }

  void delete(String id) {
    _db.db.execute('DELETE FROM products WHERE id = ?', [id]);
  }

  List<Product> getByCategoryId(String categoryId) {
    final rows = _db.db.select('SELECT * FROM products WHERE categoryId = ?', [categoryId]);
    return rows.map((row) => Product.fromMap(row)).toList();
  }

  List<Product> getByName(String name) {
    final rows = _db.db.select('SELECT * FROM products WHERE name LIKE ?', ['%$name%']);
    return rows.map((row) => Product.fromMap(row)).toList();
  }

  void updateStock(String id, int newQuantity) {
    _db.db.execute('UPDATE products SET stockQuantity = ? WHERE id = ?', [newQuantity, id]);
  }
}