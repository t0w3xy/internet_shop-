import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

class ShopDatabase {
  final Database _db;

  ShopDatabase(String path) : _db = sqlite3.open(path) {
    _createTables();
  }

  factory ShopDatabase.inApp() {
    final path = p.join(Directory.current.path, 'shop.db');
    return ShopDatabase(path);
  }

  Database get db => _db;

  void _createTables() {
    // Роли
    _db.execute('''
      CREATE TABLE IF NOT EXISTS roles (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT NOT NULL
      )
    ''');

    // Пользователи
    _db.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id TEXT PRIMARY KEY,
        email TEXT NOT NULL UNIQUE,
        username TEXT NOT NULL,
        roleId TEXT NOT NULL,
        FOREIGN KEY (roleId) REFERENCES roles(id)
      )
    ''');

    // Категории
    _db.execute('''
      CREATE TABLE IF NOT EXISTS categories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        parentCategoryId TEXT,
        FOREIGN KEY (parentCategoryId) REFERENCES categories(id)
      )
    ''');

    // Товары
    _db.execute('''
      CREATE TABLE IF NOT EXISTS products (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        stockQuantity INTEGER NOT NULL,
        categoryId TEXT NOT NULL,
        description TEXT,
        FOREIGN KEY (categoryId) REFERENCES categories(id)
      )
    ''');

    // Корзины (храним JSON для простоты)
    _db.execute('''
      CREATE TABLE IF NOT EXISTS carts (
        userId TEXT PRIMARY KEY,
        itemsJson TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
      )
    ''');

    // Отзывы
    _db.execute('''
      CREATE TABLE IF NOT EXISTS reviews (
        id TEXT PRIMARY KEY,
        productId TEXT NOT NULL,
        userId TEXT NOT NULL,
        rating INTEGER NOT NULL,
        comment TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (productId) REFERENCES products(id) ON DELETE CASCADE,
        FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
      )
    ''');
  }

  void close() {
    _db.dispose();
  }
}