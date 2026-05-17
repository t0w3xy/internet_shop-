import 'package:internet_shop/internet_shop.dart';
import 'package:test/test.dart';

void main() {
  group('Тесты валидации', () {
    test('isNotEmptyString - пустая строка', () {
      expect(isNotEmptyString(''), false);
      expect(isNotEmptyString('   '), false);
      expect(isNotEmptyString(null), false);
    });

    test('isNotEmptyString - не пустая строка', () {
      expect(isNotEmptyString('hello'), true);
      expect(isNotEmptyString('  hello  '), true);
    });

    test('isPositiveNumber - положительные числа', () {
      expect(isPositiveNumber(5), true);
      expect(isPositiveNumber(0.1), true);
      expect(isPositiveNumber(100), true);
    });

    test('isPositiveNumber - не положительные числа', () {
      expect(isPositiveNumber(0), false);
      expect(isPositiveNumber(-5), false);
      expect(isPositiveNumber(-0.5), false);
    });

    test('isValidEmail - корректные email', () {
      expect(isValidEmail('user@example.com'), true);
      expect(isValidEmail('test@mail.ru'), true);
    });

    test('isValidEmail - некорректные email', () {
      expect(isValidEmail('user@'), false);
      expect(isValidEmail('user.com'), false);
      expect(isValidEmail('user@.com'), false);
    });

    test('isValidRating - корректные рейтинги', () {
      expect(isValidRating(1), true);
      expect(isValidRating(3), true);
      expect(isValidRating(5), true);
    });

    test('isValidRating - некорректные рейтинги', () {
      expect(isValidRating(0), false);
      expect(isValidRating(6), false);
      expect(isValidRating(-1), false);
    });

    test('validateRequiredString - ошибки', () {
      expect(validateRequiredString('', 'Имя'), 'Имя не может быть пустым');
      expect(validateRequiredString('   ', 'Email'), 'Email не может быть пустым');
      expect(validateRequiredString(null, 'Телефон'), 'Телефон не может быть пустым');
    });

    test('validatePositiveNumber - ошибки', () {
      expect(validatePositiveNumber(0, 'Цена'), 'Цена должно быть больше 0');
      expect(validatePositiveNumber(-10, 'Количество'), 'Количество должно быть больше 0');
    });
  });
}