import 'functions.dart';

void main() {
  // Task 1 ==> Personal Greeting
  printWelcome("Ahmed", 20);
  print(isAdult(20));

  //--------------------------------------------//
  // Task 2 ==> Mini Calculator
  print(add(10, 5));
  print(subtract(10, 5));
  print(multiply(10, 5));
  print(divide(10, 5));
  print(divide(10, 0));

  //--------------------------------------------//
  // Task 3 ==> Shopping Bill Calculator
  print(calculateTotal(subtotal: 1000));
  print(calculateTotal(subtotal: 1000, discount: 10));
  print(calculateTotal(subtotal: 1000, discount: 10, tax: 14));

  //--------------------------------------------//
  // Task 4 ==> Student Marks Analyzer
  List<double> marks = [85, 92, 45, 70, 50, 65];
  print(calculateAverage(marks));
  print(getHighestMark(marks));
  print(getLowestMark(marks));
  print(countPassedStudents(marks));

  List<double> emptyMarks = [];
  print(calculateAverage(emptyMarks));
  print(getHighestMark(emptyMarks));
  print(getLowestMark(emptyMarks));
  print(countPassedStudents(emptyMarks));

  //--------------------------------------------//
  // Task 5 ==> Number Processor
  List<int> numbers = [1, 2, 3, 4, 5];
  print(processNumbers(numbers, doubleNumber));
  print(processNumbers(numbers, squareNumber));

  //--------------------------------------------//
  // Task 6 ==> Student Class
  Student s1 = Student("Ahmed", 20, "A");
  Student s2 = Student("Sara", 19, "B");
  Student s3 = Student("Omar", 21, "C");
  print("${s1.name} - ${s1.age} - ${s1.grade}");
  print("${s2.name} - ${s2.age} - ${s2.grade}");
  print("${s3.name} - ${s3.age} - ${s3.grade}");

  //--------------------------------------------//
  // Task 7 ==> Product Inventory
  Product p1 = Product(
    name: "Laptop",
    price: 25000,
    quantity: 3,
    category: "Electronics",
  );
  Product p2 = Product(name: "Pen", price: 10, quantity: 50);
  Product p3 = Product(
    name: "Mouse",
    price: 500,
    quantity: 12,
    category: "Accessories",
  );
  print("${p1.name} - ${p1.price} - ${p1.quantity} - ${p1.category}");
  print("${p2.name} - ${p2.price} - ${p2.quantity} - ${p2.category}");
  print("${p3.name} - ${p3.price} - ${p3.quantity} - ${p3.category}");
}

// git init
// git add README.md
// git commit -m "first commit"
// git branch -M main
// git remote add origin https://github.com/hamo-01/Eraasoft_Tasks.git
// git push -u origin main
