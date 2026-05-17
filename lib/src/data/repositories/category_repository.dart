import '../../domain/models/category.dart';
import '../shop_database.dart';

class CategoryRepository {
  final ShopDatabase _db;

  CategoryRepository(this._db);

  void create(Category category) {
    _db.db.execute(
      'INSERT INTO categories(id, name, parentCategoryId) VALUES(?, ?, ?)',
      [category.id, category.name, category.parentCategoryId],
    );
  }

  List<Category> getAll() {
    final rows = _db.db.select('SELECT * FROM categories');
    return rows.map((row) => Category.fromMap(row)).toList();
  }

  Category? getById(String id) {
    final rows = _db.db.select('SELECT * FROM categories WHERE id = ?', [id]);
    return rows.isNotEmpty ? Category.fromMap(rows.first) : null;
  }

  void update(Category category) {
    _db.db.execute(
      'UPDATE categories SET name = ?, parentCategoryId = ? WHERE id = ?',
      [category.name, category.parentCategoryId, category.id],
    );
  }

  void delete(String id) {
    _db.db.execute('DELETE FROM categories WHERE id = ?', [id]);
  }

  List<Category> getSubcategories(String parentId) {
    final rows = _db.db.select('SELECT * FROM categories WHERE parentCategoryId = ?', [parentId]);
    return rows.map((row) => Category.fromMap(row)).toList();
  }

  List<Category> getRootCategories() {
    final rows = _db.db.select('SELECT * FROM categories WHERE parentCategoryId IS NULL');
    return rows.map((row) => Category.fromMap(row)).toList();
  }
}