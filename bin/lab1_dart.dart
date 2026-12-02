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

int countGrades(List<int> grades, int target) {
  int count = 0;
  for (var grade in grades) {
    if (grade == target) count++;
  }
  return count;
}

void main() {
  List<int> grades = [5, 4, 3, 5, 4, 5, 2, 4];
  
  print('Все оценки: $grades');
  print('Средний балл: ${average(grades).toStringAsFixed(2)}');
  print('Максимальная оценка: ${findMax(grades)}');
  print('Минимальная оценка: ${findMin(grades)}');
  print('Количество пятёрок: ${countGrades(grades, 5)}');
  print('Количество двоек: ${countGrades(grades, 2)}');

  double avg = average(grades);
  if (avg >= 4.5) {
    print('Статус: Отличник');
  } else if (avg >= 3.5) {
    print('Статус: Хорошист');
  } else {
    print('Статус: Есть над чем поработать');
  }
}