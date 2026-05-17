// Валидация 1: обязательное текстовое поле (не пустое после trim)
bool isNotEmptyString(String? value) {
  return value != null && value.trim().isNotEmpty;
}

// Валидация 2: числовое поле больше 0
bool isPositiveNumber(num value) {
  return value > 0;
}

// Дополнительные валидации
bool isValidEmail(String email) {
  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
  return emailRegex.hasMatch(email);
}

bool isValidRating(int rating) {
  return rating >= 1 && rating <= 5;
}

bool isValidPrice(double price) {
  return price > 0;
}

bool isValidStock(int stock) {
  return stock >= 0;
}

// Валидации с сообщениями об ошибках
String? validateRequiredString(String? value, String fieldName) {
  if (!isNotEmptyString(value)) {
    return '$fieldName не может быть пустым';
  }
  return null;
}

String? validatePositiveNumber(num value, String fieldName) {
  if (!isPositiveNumber(value)) {
    return '$fieldName должно быть больше 0';
  }
  return null;
}