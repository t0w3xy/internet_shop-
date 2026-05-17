import 'dart:io';
import 'package:internet_shop/internet_shop.dart';
import 'package:test/test.dart';
import 'package:path/path.dart' as p;

void main() {
  late ShopDatabase db;
  late UserRepository userRepo;
  late RoleRepository roleRepo;
  late ProductRepository productRepo;
  late CategoryRepository categoryRepo;
  
  setUp(() {
    // Создаём временную БД для тестов
    final tempPath = p.join(Directory.current.path, 'test_shop.db');
    db = ShopDatabase(tempPath);
    userRepo = UserRepository(db);
    roleRepo = RoleRepository(db);
    productRepo = ProductRepository(db);
    categoryRepo = CategoryRepository(db);
    
    // Добавляем тестовые данные
    roleRepo.create(Role(id: '1', name: 'admin', description: 'Admin'));
    roleRepo.create(Role(id: '2', name: 'user', description: 'User'));
    categoryRepo.create(Category(id: 'cat1', name: 'Electronics'));
  });
  
  tearDown(() {
    db.close();
    // Удаляем временную БД
    final tempPath = p.join(Directory.current.path, 'test_shop.db');
    File(tempPath).deleteSync();
  });
  
  group('Тесты UserRepository', () {
    test('Создание и чтение пользователя', () {
      final user = User(
        id: 'u1',
        email: 'test@example.com',
        username: 'tester',
        roleId: '2',
      );
      
      userRepo.create(user);
      final found = userRepo.getById('u1');
      
      expect(found, isNotNull);
      expect(found!.id, user.id);
      expect(found.email, user.email);
    });
    
    test('Обновление пользователя', () {
      final user = User(
        id: 'u2',
        email: 'old@example.com',
        username: 'oldname',
        roleId: '2',
      );
      
      userRepo.create(user);
      
      final updated = User(
        id: 'u2',
        email: 'new@example.com',
        username: 'newname',
        roleId: '2',
      );
      
      userRepo.update(updated);
      final found = userRepo.getById('u2');
      
      expect(found!.email, 'new@example.com');
      expect(found.username, 'newname');
    });
    
    test('Удаление пользователя', () {
      final user = User(
        id: 'u3',
        email: 'delete@example.com',
        username: 'delete',
        roleId: '2',
      );
      
      userRepo.create(user);
      expect(userRepo.getById('u3'), isNotNull);
      
      userRepo.delete('u3');
      expect(userRepo.getById('u3'), isNull);
    });
  });
  
  group('Тесты ProductRepository', () {
    test('Создание и чтение товара', () {
      final product = Product(
        id: 'p1',
        name: 'Laptop',
        price: 1000.0,
        stockQuantity: 5,
        categoryId: 'cat1',
        description: 'Gaming laptop',
      );
      
      productRepo.create(product);
      final found = productRepo.getById('p1');
      
      expect(found, isNotNull);
      expect(found!.name, 'Laptop');
      expect(found.price, 1000.0);
    });
    
    test('Поиск товаров по категории', () {
      final product1 = Product(
        id: 'p1',
        name: 'Phone',
        price: 500.0,
        stockQuantity: 10,
        categoryId: 'cat1',
        description: '',
      );
      
      final product2 = Product(
        id: 'p2',
        name: 'Tablet',
        price: 300.0,
        stockQuantity: 8,
        categoryId: 'cat1',
        description: '',
      );
      
      productRepo.create(product1);
      productRepo.create(product2);
      
      final products = productRepo.getByCategoryId('cat1');
      expect(products.length, 2);
    });
  });
  
  group('Тесты CategoryRepository', () {
    test('Создание и чтение категории', () {
      final category = Category(
        id: 'cat2',
        name: 'Phones',
        parentCategoryId: 'cat1',
      );
      
      categoryRepo.create(category);
      final found = categoryRepo.getById('cat2');
      
      expect(found, isNotNull);
      expect(found!.name, 'Phones');
      expect(found.parentCategoryId, 'cat1');
    });
    
    test('Получение всех категорий', () {
      final categories = categoryRepo.getAll();
      expect(categories.length, greaterThanOrEqualTo(1));
    });
  });
  
  group('Тесты RoleRepository', () {
    test('Создание и чтение роли', () {
      final role = Role(
        id: '3',
        name: 'moderator',
        description: 'Модератор',
      );
      
      roleRepo.create(role);
      final found = roleRepo.getById('3');
      
      expect(found, isNotNull);
      expect(found!.name, 'moderator');
    });
    
    test('Получение всех ролей', () {
      final roles = roleRepo.getAll();
      expect(roles.length, greaterThanOrEqualTo(2));
    });
  });
}