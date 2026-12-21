//--------------------------------------------//
// Task 1
void printWelcome(String name, int age) {
  print("Welcome $name! You are $age years old.");
}

bool isAdult(int age) {
  if (age >= 18) {
    return true;
  } else {
    return false;
  }
}

//--------------------------------------------//
// Task 2
double add(double a, double b) {
  return a + b;
}

double subtract(double a, double b) {
  return a - b;
}

double multiply(double a, double b) {
  return a * b;
}

double divide(double a, double b) {
  if (b == 0) {
    print("Cannot divide by zero");
    return 0;
  } else {
    return a / b;
  }
}

//--------------------------------------------//
// Task 3
double calculateTotal({
  required double subtotal,
  double discount = 0,
  double tax = 0,
}) {
  double afterDiscount = subtotal - (subtotal * discount / 100);
  double finalPrice = afterDiscount + (afterDiscount * tax / 100);
  return finalPrice;
}

//--------------------------------------------//
// Task 4
double calculateAverage(List<double> marks) {
  if (marks.isEmpty) {
    return 0;
  }
  double sum = 0;
  for (int i = 0; i < marks.length; i++) {
    sum = sum + marks[i];
  }
  return sum / marks.length;
}

double getHighestMark(List<double> marks) {
  if (marks.isEmpty) {
    return 0;
  }
  double highest = marks[0];
  for (int i = 0; i < marks.length; i++) {
    if (marks[i] > highest) {
      highest = marks[i];
    }
  }
  return highest;
}

double getLowestMark(List<double> marks) {
  if (marks.isEmpty) {
    return 0;
  }
  double lowest = marks[0];
  for (int i = 0; i < marks.length; i++) {
    if (marks[i] < lowest) {
      lowest = marks[i];
    }
  }
  return lowest;
}

int countPassedStudents(List<double> marks, {double passMark = 50}) {
  if (marks.isEmpty) {
    return 0;
  }
  int count = 0;
  for (int i = 0; i < marks.length; i++) {
    if (marks[i] >= passMark) {
      count++;
    }
  }
  return count;
}

//--------------------------------------------//
// Task 5
int doubleNumber(int x) => x * 2;

int squareNumber(int x) {
  return x * x;
}

List<int> processNumbers(List<int> numbers, int Function(int) op) {
  List<int> result = [];
  for (int i = 0; i < numbers.length; i++) {
    result.add(op(numbers[i]));
  }
  return result;
}

//--------------------------------------------//
// Task 6
class Student {
  String name;
  int age;
  String grade;

  Student(this.name, this.age, this.grade);
}

//--------------------------------------------//
// Task 7
class Product {
  String name;
  double price;
  int quantity;
  String category;

  Product({
    required this.name,
    required this.price,
    required this.quantity,
    this.category = "General",
  });
}
