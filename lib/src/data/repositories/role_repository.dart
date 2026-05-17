import '../../domain/models/role.dart';
import '../shop_database.dart';

class RoleRepository {
  final ShopDatabase _db;

  RoleRepository(this._db);

  void create(Role role) {
    _db.db.execute(
      'INSERT INTO roles(id, name, description) VALUES(?, ?, ?)',
      [role.id, role.name, role.description],
    );
  }

  List<Role> getAll() {
    final rows = _db.db.select('SELECT * FROM roles');
    return rows.map((row) => Role.fromMap(row)).toList();
  }

  Role? getById(String id) {
    final rows = _db.db.select('SELECT * FROM roles WHERE id = ?', [id]);
    return rows.isNotEmpty ? Role.fromMap(rows.first) : null;
  }

  Role? getByName(String name) {
    final rows = _db.db.select('SELECT * FROM roles WHERE name = ?', [name]);
    return rows.isNotEmpty ? Role.fromMap(rows.first) : null;
  }

  void update(Role role) {
    _db.db.execute(
      'UPDATE roles SET name = ?, description = ? WHERE id = ?',
      [role.name, role.description, role.id],
    );
  }

  void delete(String id) {
    _db.db.execute('DELETE FROM roles WHERE id = ?', [id]);
  }
}