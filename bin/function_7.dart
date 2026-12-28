// Task 1 ==> Bank Account
class BankAccount {
  String _accountHolder;
  int _accountNumber;
  double _balance;
  BankAccount(this._accountHolder, this._accountNumber, this._balance);
  String get accountHolder => _accountHolder;
  int get accountNumber => _accountNumber;
  double get balance => _balance;

  set accounhtHolder(String value) {
    _accountHolder = value;
  }

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    } else if (amount <= 0) {
      print("Your balance can't be zero or negative");
    } else {
      print("The amount can't be zero");
    }
  }

  void withdraw(double amount) {
    if (amount <= _balance && amount > 0) {
      _balance = _balance - amount;
    } else if (amount <= 0) {
      print("Your balance can't be zero or negative");
    } else {
      print("The amount is more balance");
    }
  }
}

//---------------------------------------//
// Task 2 ==> Employee Management
// Task 2 ==> Employee Management
class EmployeeInfo {
  String _name;
  int _employeeid;
  double _salary;
  String _department;

  EmployeeInfo({
    required String name,
    required int employeeId,
    required double salary,
    required String department,
  }) : _name = name,
       _employeeid = employeeId,
       _salary = salary >= 0 ? salary : 0,
       _department = department;

  String get name => _name;
  int get employeeId => _employeeid;
  double get salary => _salary;
  String get department => _department;

  set salary(double value) {
    if (value >= 0) {
      _salary = value;
    } else {
      print("Salary can't be negative");
    }
  }

  double increaseSalary({required double amount}) {
    if (amount > 0) {
      _salary += amount;
    } else {
      print("Increase amount must be positive");
    }
    return _salary;
  }

  void displayInfo() {
    print("Name: $_name");
    print("Employee ID: $_employeeid");
    print("Salary: $_salary");
    print("Department: $_department");
  }
}

//---------------------------------------//
// Task 3 ==> Animal
class Animal {
  String name;
  int age;
  Animal(this.name, this.age);
  void eat() {
    print("the animal is eating");
  }

  void makeSound() {
    print("");
  }
}

class Cat extends Animal {
  Cat(super.name, super.age);

  @override
  void makeSound() {
    print("Meow");
  }
}

class Dog extends Animal {
  Dog(super.name, super.age);

  @override
  void makeSound() {
    print("Woof Woof");
  }
}

class Bird extends Animal {
  Bird(super.name, super.age);

  @override
  void makeSound() {
    print("Tweet Tweet");
  }
}

//---------------------------------------//
// Task 4 ==> Student
class Student {
  String _Name;
  int _StudentId;
  int _Grade;

  Student({required String name, required int studentId, required int grade})
    : _Name = name,
      _StudentId = studentId,
      _Grade = (grade >= 0 && grade <= 100) ? grade : 0;

  String get name => _Name;
  int get studentId => _StudentId;
  int get grade => _Grade;

  set name(String hisName) {
    _Name = hisName;
  }

  set grade(int mark) {
    if (mark < 0) {
      print("The grade can't be negative");
    } else if (mark <= 100) {
      _Grade = mark;
    } else {
      print("Invalid grade ($mark). Must be between 0 and 100.");
    }
  }

  void displayDetails() {
    print("Name: $_Name");
    print("Student ID: $_StudentId");
    print("Grade: $_Grade");
  }
}

//---------------------------------------//
// Task 5 ==> Employee
class Employee {
  String name;
  int employeeId;
  double _salary;

  Employee({
    required this.name,
    required this.employeeId,
    required double salary,
  }) : _salary = salary >= 0 ? salary : 0;

  double get salary => _salary;

  set salary(double newSalary) {
    if (newSalary >= 0) {
      _salary = newSalary;
    } else {
      print("Salary can't be negative");
    }
  }

  void displayRole() {
    print("I am an Employee");
  }
}

class Manager extends Employee {
  int teamSize;

  Manager({
    required super.name,
    required super.employeeId,
    required super.salary,
    required this.teamSize,
  });

  @override
  void displayRole() {
    print("I am a Manager");
  }
}

class Developer extends Employee {
  String programmingLanguage;

  Developer({
    required super.name,
    required super.employeeId,
    required super.salary,
    required this.programmingLanguage,
  });

  @override
  void displayRole() {
    print("I am a Developer");
  }
}
