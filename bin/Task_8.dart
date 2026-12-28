import 'function_8.dart';

void main() {
  // Task 1 ==> Banking System
  Bank bank = Bank();
  BankAccount acc1 = BankAccount("101", "Ali", 5000);
  BankAccount acc2 = BankAccount("102", "Mona", 2000);
  bank.addAccount(acc1);
  bank.addAccount(acc2);
  acc1.deposit(1000);
  acc1.withdraw(7000);
  bank.transfer("101", "102", 1500);
  bank.showAccounts();

  // Task 2 ==> Library Management System
  Library library = Library(5);
  Member member1 = Member("Omar", 1);
  library.addBook(Book("Dart Basics", "Ahmed", true, 3));
  library.searchBook("Dart Basics");
  library.borrowBook("Dart Basics", member1);
  library.borrowBook("Dart Basics", member1);
  library.returnBook("Dart Basics");

  // Task 3 ==> Vehicle Rental System
  Car car = Car("Toyota", 500, false, 4);
  Motorcycle moto = Motorcycle("Yamaha", 200, false, true);
  Truck truck = Truck("Volvo", 900, false, 5);

  car.rentVehicle();
  car.rentVehicle();
  print("Car cost: ${car.calculateCost(3, true)}");
  print("Moto cost: ${moto.calculateCost(2, false)}");
  print("Truck cost: ${truck.calculateCost(2, true)}");
  car.returnVehicle();

  // Task 4 ==> E-Commerce Shopping System
  Product phone = Product("Phone", 10000, 10);
  Product mouse = Product("Mouse", 500, 20);
  ShoppingCart cart = ShoppingCart();
  cart.addItem(phone, 1);
  cart.addItem(mouse, 2);
  cart.checkout(10, "Card", true);
  print("Phone stock left: ${phone.stock}");
}

// git init
// git add README.md
// git commit -m "first commit"
// git branch -M main
// git remote add origin https://github.com/hamo-01/Eraasoft_Tasks.git
// git push -u origin main
