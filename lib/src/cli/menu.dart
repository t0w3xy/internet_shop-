import 'dart:io';
import '../../internet_shop.dart';

void runMenu(ShopDatabase db) {
  final userRepo = UserRepository(db);
  final productRepo = ProductRepository(db);
  final categoryRepo = CategoryRepository(db);
  final cartRepo = CartRepository(db);
  final roleRepo = RoleRepository(db);
  final reviewRepo = ReviewRepository(db);

  // Инициализация тестовых данных
  _initData(roleRepo, categoryRepo);

  while (true) {
    print('\n=== ИНТЕРНЕТ-МАГАЗИН ===');
    print('1. Пользователи');
    print('2. Товары');
    print('3. Категории');
    print('4. Корзины');
    print('5. Отзывы');
    print('6. Роли');
    print('7. ПОКАЗАТЬ ВСЁ');
    print('0. Выход');
    stdout.write('Выберите пункт: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    
    switch (choice) {
      case '1':
        _userMenu(userRepo, roleRepo);
        break;
      case '2':
        _productMenu(productRepo, categoryRepo);
        break;
      case '3':
        _categoryMenu(categoryRepo);
        break;
      case '4':
        _cartMenu(cartRepo, userRepo, productRepo);
        break;
      case '5':
        _reviewMenu(reviewRepo, userRepo, productRepo);
        break;
      case '6':
        _roleMenu(roleRepo);
        break;
      case '7':
        _showAll(userRepo, productRepo, categoryRepo, roleRepo, reviewRepo);
        break;
      case '0':
        print('До свидания!');
        return;
      default:
        print('Неизвестная команда');
    }
  }
}

void _initData(RoleRepository roleRepo, CategoryRepository categoryRepo) {
  if (roleRepo.getAll().isEmpty) {
    roleRepo.create(Role(id: '1', name: 'admin', description: 'Администратор'));
    roleRepo.create(Role(id: '2', name: 'user', description: 'Пользователь'));
  }
  
  if (categoryRepo.getAll().isEmpty) {
    categoryRepo.create(Category(id: '1', name: 'Смартфоны'));
    categoryRepo.create(Category(id: '2', name: 'Ноутбуки'));
    categoryRepo.create(Category(id: '3', name: 'Аксессуары'));
  }
}

void _userMenu(UserRepository userRepo, RoleRepository roleRepo) {
  while (true) {
    print('\n--- Управление пользователями ---');
    print('1. Создать');
    print('2. Список всех');
    print('3. Найти по ID');
    print('4. Обновить');
    print('5. Удалить');
    print('0. Назад');
    stdout.write('Выберите: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    
    switch (choice) {
      case '1':
        final id = InputHelper.askString('ID');
        final email = InputHelper.askEmail('Email');
        final username = InputHelper.askString('Имя');
        print('Доступные роли:');
        for (final r in roleRepo.getAll()) {
          print('  ${r.id}: ${r.name}');
        }
        final roleId = InputHelper.askString('ID роли');
        userRepo.create(User(id: id, email: email, username: username, roleId: roleId));
        print('Пользователь создан');
        break;
      case '2':
        final users = userRepo.getAll();
        if (users.isEmpty) print('Нет пользователей');
        for (final u in users) {
          print('${u.id}: ${u.username} (${u.email})');
        }
        break;
      case '3':
        final id = InputHelper.askString('ID');
        final user = userRepo.getById(id);
        if (user != null) {
          print('ID: ${user.id}\nИмя: ${user.username}\nEmail: ${user.email}');
        } else {
          print('Не найден');
        }
        break;
      case '4':
        final id = InputHelper.askString('ID для обновления');
        final user = userRepo.getById(id);
        if (user != null) {
          final email = InputHelper.askEmail('Email (${user.email})');
          final username = InputHelper.askString('Имя (${user.username})');
          userRepo.update(User(id: user.id, email: email, username: username, roleId: user.roleId));
          print('Обновлён');
        } else {
          print('Не найден');
        }
        break;
      case '5':
        final id = InputHelper.askString('ID для удаления');
        userRepo.delete(id);
        print('Удалён');
        break;
      case '0':
        return;
    }
  }
}

void _productMenu(ProductRepository productRepo, CategoryRepository categoryRepo) {
  while (true) {
    print('\n--- Управление товарами ---');
    print('1. Создать');
    print('2. Список всех');
    print('3. Найти по ID');
    print('4. Обновить');
    print('5. Удалить');
    print('0. Назад');
    stdout.write('Выберите: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    
    switch (choice) {
      case '1':
        final id = InputHelper.askString('ID');
        final name = InputHelper.askString('Название');
        final price = InputHelper.askDouble('Цена');
        final stock = InputHelper.askInt('Количество');
        print('Категории:');
        for (final c in categoryRepo.getAll()) {
          print('  ${c.id}: ${c.name}');
        }
        final categoryId = InputHelper.askString('ID категории');
        final description = InputHelper.askString('Описание', required: false);
        productRepo.create(Product(
          id: id,
          name: name,
          price: price,
          stockQuantity: stock,
          categoryId: categoryId,
          description: description,
        ));
        print('Товар создан');
        break;
      case '2':
        final products = productRepo.getAll();
        if (products.isEmpty) print('Нет товаров');
        for (final p in products) {
          print('${p.id}: ${p.name} - ${p.price}₽ (${p.stockQuantity} шт.)');
        }
        break;
      case '3':
        final id = InputHelper.askString('ID');
        final product = productRepo.getById(id);
        if (product != null) {
          print('ID: ${product.id}\nНазвание: ${product.name}\nЦена: ${product.price}₽\nОстаток: ${product.stockQuantity}');
        } else {
          print('Не найден');
        }
        break;
      case '4':
        final id = InputHelper.askString('ID для обновления');
        final product = productRepo.getById(id);
        if (product != null) {
          final name = InputHelper.askString('Название (${product.name})');
          final price = InputHelper.askDouble('Цена (${product.price})');
          final stock = InputHelper.askInt('Количество (${product.stockQuantity})');
          productRepo.update(Product(
            id: product.id,
            name: name,
            price: price,
            stockQuantity: stock,
            categoryId: product.categoryId,
            description: product.description,
          ));
          print('Обновлён');
        } else {
          print('Не найден');
        }
        break;
      case '5':
        final id = InputHelper.askString('ID для удаления');
        productRepo.delete(id);
        print('Удалён');
        break;
      case '0':
        return;
    }
  }
}

void _categoryMenu(CategoryRepository categoryRepo) {
  while (true) {
    print('\n--- Управление категориями ---');
    print('1. Создать');
    print('2. Список всех');
    print('3. Найти по ID');
    print('4. Обновить');
    print('5. Удалить');
    print('0. Назад');
    stdout.write('Выберите: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    
    switch (choice) {
      case '1':
        final id = InputHelper.askString('ID');
        final name = InputHelper.askString('Название');
        final parentId = InputHelper.askString('ID родителя (опционально)', required: false);
        categoryRepo.create(Category(
          id: id,
          name: name,
          parentCategoryId: parentId.isEmpty ? null : parentId,
        ));
        print('Категория создана');
        break;
      case '2':
        final categories = categoryRepo.getAll();
        if (categories.isEmpty) print('Нет категорий');
        for (final c in categories) {
          print('${c.id}: ${c.name}');
        }
        break;
      case '3':
        final id = InputHelper.askString('ID');
        final category = categoryRepo.getById(id);
        if (category != null) {
          print('ID: ${category.id}\nНазвание: ${category.name}');
        } else {
          print('Не найден');
        }
        break;
      case '4':
        final id = InputHelper.askString('ID для обновления');
        final category = categoryRepo.getById(id);
        if (category != null) {
          final name = InputHelper.askString('Название (${category.name})');
          categoryRepo.update(Category(
            id: category.id,
            name: name,
            parentCategoryId: category.parentCategoryId,
          ));
          print('Обновлена');
        } else {
          print('Не найдена');
        }
        break;
      case '5':
        final id = InputHelper.askString('ID для удаления');
        categoryRepo.delete(id);
        print('Удалена');
        break;
      case '0':
        return;
    }
  }
}

void _cartMenu(CartRepository cartRepo, UserRepository userRepo, ProductRepository productRepo) {
  while (true) {
    print('\n--- Управление корзинами ---');
    print('1. Показать корзину');
    print('2. Добавить товар');
    print('3. Удалить товар');
    print('4. Очистить корзину');
    print('0. Назад');
    stdout.write('Выберите: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    
    switch (choice) {
      case '1':
        final userId = InputHelper.askString('ID пользователя');
        final cart = cartRepo.getByUserId(userId);
        if (cart == null || cart.items.isEmpty) {
          print('Корзина пуста');
        } else {
          double total = 0;
          for (final item in cart.items) {
            final product = productRepo.getById(item.productId);
            if (product != null) {
              final subtotal = product.price * item.quantity;
              total += subtotal;
              print('${product.name} x${item.quantity} = $subtotal₽');
            }
          }
          print('Итого: $total₽');
        }
        break;
      case '2':
        final userId = InputHelper.askString('ID пользователя');
        final productId = InputHelper.askString('ID товара');
        final quantity = InputHelper.askInt('Количество');
        cartRepo.addItem(userId, productId, quantity);
        print('Товар добавлен');
        break;
      case '3':
        final userId = InputHelper.askString('ID пользователя');
        final productId = InputHelper.askString('ID товара');
        cartRepo.removeItem(userId, productId);
        print('Товар удалён');
        break;
      case '4':
        final userId = InputHelper.askString('ID пользователя');
        cartRepo.clearCart(userId);
        print('Корзина очищена');
        break;
      case '0':
        return;
    }
  }
}

void _reviewMenu(ReviewRepository reviewRepo, UserRepository userRepo, ProductRepository productRepo) {
  while (true) {
    print('\n--- Управление отзывами ---');
    print('1. Добавить');
    print('2. Список всех');
    print('3. Отзывы на товар');
    print('4. Удалить');
    print('0. Назад');
    stdout.write('Выберите: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    
    switch (choice) {
      case '1':
        final id = InputHelper.askString('ID');
        final productId = InputHelper.askString('ID товара');
        final userId = InputHelper.askString('ID пользователя');
        final rating = InputHelper.askRating('Рейтинг');
        final comment = InputHelper.askString('Комментарий');
        reviewRepo.create(Review(
          id: id,
          productId: productId,
          userId: userId,
          rating: rating,
          comment: comment,
          createdAt: DateTime.now(),
        ));
        print('Отзыв добавлен');
        break;
      case '2':
        final reviews = reviewRepo.getAll();
        if (reviews.isEmpty) print('Нет отзывов');
        for (final r in reviews) {
          print('${r.id}: ${r.rating}/5 - ${r.comment}');
        }
        break;
      case '3':
        final productId = InputHelper.askString('ID товара');
        final reviews = reviewRepo.getByProductId(productId);
        if (reviews.isEmpty) print('Нет отзывов');
        for (final r in reviews) {
          print('${r.rating}/5: ${r.comment}');
        }
        break;
      case '4':
        final id = InputHelper.askString('ID отзыва');
        reviewRepo.delete(id);
        print('Удалён');
        break;
      case '0':
        return;
    }
  }
}

void _roleMenu(RoleRepository roleRepo) {
  while (true) {
    print('\n--- Управление ролями ---');
    print('1. Создать');
    print('2. Список всех');
    print('3. Обновить');
    print('4. Удалить');
    print('0. Назад');
    stdout.write('Выберите: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    
    switch (choice) {
      case '1':
        final id = InputHelper.askString('ID');
        final name = InputHelper.askString('Название');
        final description = InputHelper.askString('Описание');
        roleRepo.create(Role(id: id, name: name, description: description));
        print('Роль создана');
        break;
      case '2':
        final roles = roleRepo.getAll();
        if (roles.isEmpty) print('Нет ролей');
        for (final r in roles) {
          print('${r.id}: ${r.name} - ${r.description}');
        }
        break;
      case '3':
        final id = InputHelper.askString('ID для обновления');
        final role = roleRepo.getById(id);
        if (role != null) {
          final name = InputHelper.askString('Название (${role.name})');
          final description = InputHelper.askString('Описание (${role.description})');
          roleRepo.update(Role(id: role.id, name: name, description: description));
          print('Обновлена');
        } else {
          print('Не найдена');
        }
        break;
      case '4':
        final id = InputHelper.askString('ID для удаления');
        roleRepo.delete(id);
        print('Удалена');
        break;
      case '0':
        return;
    }
  }
}

void _showAll(
  UserRepository userRepo,
  ProductRepository productRepo,
  CategoryRepository categoryRepo,
  RoleRepository roleRepo,
  ReviewRepository reviewRepo,
) {
  print('\n' + '=' * 50);
  print('ПОЛНЫЙ ДАМП БАЗЫ ДАННЫХ');
  print('=' * 50);
  
  print('\n--- Роли ---');
  for (final r in roleRepo.getAll()) {
    print('  ${r.id}: ${r.name}');
  }
  
  print('\n--- Пользователи ---');
  for (final u in userRepo.getAll()) {
    print('  ${u.id}: ${u.username} (${u.email})');
  }
  
  print('\n--- Категории ---');
  for (final c in categoryRepo.getAll()) {
    print('  ${c.id}: ${c.name}');
  }
  
  print('\n--- Товары ---');
  for (final p in productRepo.getAll()) {
    print('  ${p.id}: ${p.name} - ${p.price}₽ (${p.stockQuantity} шт.)');
  }
  
  print('\n--- Отзывы ---');
  for (final r in reviewRepo.getAll()) {
    print('  ${r.id}: товар ${r.productId} - ${r.rating}/5');
  }
  
  print('\n' + '=' * 50);
}