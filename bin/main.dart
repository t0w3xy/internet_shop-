import 'package:internet_shop/internet_shop.dart';

void main(List<String> arguments) {
  final db = ShopDatabase.inApp();
  try {
    print('''
╔══════════════════════════════════════════════════════════╗
║     ДОБРО ПОЖАЛОВАТЬ В ИНТЕРНЕТ-МАГАЗИН ЭЛЕКТРОНИКИ     ║
╚══════════════════════════════════════════════════════════╝''');
    runMenu(db);
  } finally {
    db.close();
    print('До свидания!');
  }
}