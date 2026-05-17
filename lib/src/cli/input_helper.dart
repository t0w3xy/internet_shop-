import 'dart:io';

// Валидаторы прямо в этом файле
bool _isNotEmptyString(String? value) {
  return value != null && value.trim().isNotEmpty;
}

bool _isPositiveNumber(num value) {
  return value > 0;
}

bool _isValidEmail(String email) {
  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
  return emailRegex.hasMatch(email);
}

bool _isValidRating(int rating) {
  return rating >= 1 && rating <= 5;
}

class InputHelper {
  static String askString(String prompt, {bool required = true}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync()?.trim() ?? '';
      
      if (required && !_isNotEmptyString(input)) {
        print('Ошибка: поле не может быть пустым');
        continue;
      }
      return input;
    }
  }

  static double askDouble(String prompt, {bool positive = true}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync()?.trim() ?? '';
      
      try {
        final value = double.parse(input);
        if (positive && !_isPositiveNumber(value)) {
          print('Ошибка: значение должно быть больше 0');
          continue;
        }
        return value;
      } catch (_) {
        print('Ошибка: введите корректное число');
      }
    }
  }

  static int askInt(String prompt, {bool positive = true}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync()?.trim() ?? '';
      
      try {
        final value = int.parse(input);
        if (positive && !_isPositiveNumber(value)) {
          print('Ошибка: значение должно быть больше 0');
          continue;
        }
        return value;
      } catch (_) {
        print('Ошибка: введите корректное целое число');
      }
    }
  }

  static DateTime askDateTime(String prompt) {
    while (true) {
      stdout.write('$prompt (ГГГГ-ММ-ДД ЧЧ:ММ): ');
      final input = stdin.readLineSync()?.trim() ?? '';
      
      try {
        DateTime? parsed;
        
        if (input.contains(' ')) {
          final parts = input.split(' ');
          final dateParts = parts[0].split('-');
          final timeParts = parts[1].split(':');
          parsed = DateTime(
            int.parse(dateParts[0]),
            int.parse(dateParts[1]),
            int.parse(dateParts[2]),
            int.parse(timeParts[0]),
            int.parse(timeParts[1]),
          );
        } else {
          parsed = DateTime.parse(input);
        }
        
        return parsed;
      } catch (_) {
        print('Ошибка: введите корректную дату и время');
      }
    }
  }

  static String askEmail(String prompt) {
    while (true) {
      final email = askString(prompt);
      if (_isValidEmail(email)) return email;
      print('Ошибка: введите корректный email');
    }
  }

  static int askRating(String prompt) {
    while (true) {
      final rating = askInt(prompt);
      if (_isValidRating(rating)) return rating;
      print('Ошибка: рейтинг должен быть от 1 до 5');
    }
  }
}