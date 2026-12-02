double average(List<int> grades) {
  if (grades.isEmpty) return 0;
  int sum = 0;
  for (var grade in grades) {
    sum += grade;
  }
  return sum / grades.length;
}

int findMax(List<int> grades) {
  if (grades.isEmpty) return 0;
  int max = grades[0];
  for (var grade in grades) {
    if (grade > max) max = grade;
  }
  return max;
}

int findMin(List<int> grades) {
  if (grades.isEmpty) return 0;
  int min = grades[0];
  for (var grade in grades) {
    if (grade < min) min = grade;
  }
  return min;
}

String getStatus(double avg) {
  if (avg >= 4.5) return 'Отлично';
  if (avg >= 3.5) return 'Хорошо';
  return 'Удовлетворительно';
}

void main() {
  print('Анализатор оценок');
  
  List<String> names = ['Артём Иванов', 'Мария Петрова', 'Иван Сидоров'];
  List<List<int>> allGrades = [
    [5, 4, 5, 3, 4, 5],
    [4, 4, 5, 5, 4, 5],
    [3, 3, 4, 2, 3, 4]
  ];

  int excellentCount = 0;

  for (int i = 0; i < names.length; i++) {
    print('\n ${names[i]}');
    print('Оценки: ${allGrades[i]}');
    
    double avg = average(allGrades[i]);
    print('Среднее: ${avg.toStringAsFixed(2)}');
    print('Макс: ${findMax(allGrades[i])}, Мин: ${findMin(allGrades[i])}');
    
    String status = getStatus(avg);
    print('Итог: $status');
    
    if (status == 'Отлично') {
      excellentCount++;
    }
  }

  print('\nОбщая статистика');
  print('Всего студентов: ${names.length}');
  print('Отличников: $excellentCount из ${names.length}');
}