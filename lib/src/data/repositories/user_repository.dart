import '../../domain/models/user.dart';
import '../shop_database.dart';

class UserRepository {
  final ShopDatabase _db;

  UserRepository(this._db);

  void create(User user) {
    _db.db.execute(
      'INSERT INTO users(id, email, username, roleId) VALUES(?, ?, ?, ?)',
      [user.id, user.email, user.username, user.roleId],
    );
  }

  List<User> getAll() {
    final rows = _db.db.select('SELECT * FROM users');
    return rows.map((row) => User.fromMap(row)).toList();
  }

  User? getById(String id) {
    final rows = _db.db.select('SELECT * FROM users WHERE id = ?', [id]);
    return rows.isNotEmpty ? User.fromMap(rows.first) : null;
  }

  User? getByEmail(String email) {
    final rows = _db.db.select('SELECT * FROM users WHERE email = ?', [email]);
    return rows.isNotEmpty ? User.fromMap(rows.first) : null;
  }

  void update(User user) {
    _db.db.execute(
      'UPDATE users SET email = ?, username = ?, roleId = ? WHERE id = ?',
      [user.email, user.username, user.roleId, user.id],
    );
  }

  void delete(String id) {
    _db.db.execute('DELETE FROM users WHERE id = ?', [id]);
  }

  List<User> getByRoleId(String roleId) {
    final rows = _db.db.select('SELECT * FROM users WHERE roleId = ?', [roleId]);
    return rows.map((row) => User.fromMap(row)).toList();
  }
}