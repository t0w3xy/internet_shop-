# internet_shop — модульное CLI-приложение на Dart

Консольное приложение для управления интернет-магазином электронной техники с хранением данных в SQLite.

## Предметная область

Система интернет-магазина электронной техники:

- пользователи (User);
- роли (Role);
- категории товаров (Category);
- товары (Product);
- корзина покупок (Cart);
- отзывы на товары (Review).

## Архитектура и структура папок

Проект разделен на модули по слоям:

```text
lib/
  internet_shop.dart           # публичный экспорт
  src/
    domain/                    # сущности и валидация
      models/
        user.dart
        role.dart
        category.dart
        product.dart
        cart.dart
        review.dart
      validators/
        validators.dart
    data/                      # SQLite и SQL-логика
      shop_database.dart
      repositories/
        user_repository.dart
        role_repository.dart
        category_repository.dart
        product_repository.dart
        cart_repository.dart
        review_repository.dart
    cli/                       # меню и обработка ввода
      menu.dart
      input_helper.dart
bin/
  main.dart                    # точка входа
test/
  domain_test.dart             # тесты моделей
  data_test.dart               # тесты репозиториев
  validation_test.dart         # тесты валидации