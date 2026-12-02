void main() {
  String name = 'Артём';
  int age = 20;
  double height = 1.75;
  bool isStudent = true;

  print('--- 2.1. Переменные ---');
  print(name);
  print(age);
  print(height);
  print(isStudent);

  print('\n--- 2.2. Интерполяция ---');
  print('Привет, $name! Тебе $age лет.');
  print('Через 5 лет тебе будет ${age + 5} лет.');
  print('Рост: ${height} м, студент: $isStudent');


  print('\n--- 2.3. Вывод типа var ---');
  var score = 95;
  var language = 'Dart';
  print('$language: $score');

  print('\n--- 2.4 и 2.5. final и const ---');
  final String lang = 'Dart';
  final int releaseYear = 2011;
  const String appName = 'Lab1';
  final int startYear = 2026;
  print('$appName started in $startYear');
  print('$lang created in $releaseYear');

  print('\n--- 2.6. Null Safety ---');
  String? city = null;
  
  if (city != null) {
    print(city.toUpperCase());
  } else {
    print('Город не указан (city == null)');
  }

  print(city?.toUpperCase());

  String? nickname = null;
  String display = nickname ?? 'Аноним';
  print(display);

  print('\n--- 2.7. Коллекции ---');

  List<String> fruits = ['яблоко', 'банан', 'груша'];
  fruits.add('апельсин');
  print(fruits[0]);
  print(fruits.length);

 
  Map<String, dynamic> person = {'name': 'Артём', 'age': 20};
  print(person['name']);
  person['city'] = 'Волжский';
  print(person);


  Set<int> ids = {1, 2, 3, 2, 1};
  print(ids);
  print(ids.length);

 
  List<String> fruits2 = ['яблоко', 'банан', 'груша'];
  for (var fruit in fruits2) {
    print(fruit);
  }
}