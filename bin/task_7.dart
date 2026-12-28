import 'function_7.dart';

void main() {
  // Task 1 ==> Bank Account
  BankAccount acc = BankAccount("Ahmed", 12313313131312, 5000.0);

  acc.deposit(0);
  acc.deposit(660);
  acc.deposit(-700);
  print(acc.balance);
  acc.withdraw(-600);
  acc.withdraw(50000);
  acc.withdraw(500);
  acc.withdraw(0);
  print(acc.balance);

  //---------------------------------------//
  // Task 2 ==> Employee Management
  EmployeeInfo emp1 = EmployeeInfo(
    name: "mohamed",
    employeeId: 3245673,
    salary: 20000.0,
    department: "Engineering",
  );

  emp1.displayInfo();
  emp1.increaseSalary(amount: 3000);
  print("Salary after increase: ${emp1.salary}");

  emp1.salary = -500;
  print("Salary after invalid setter: ${emp1.salary}");

  //---------------------------------------//
  // Task 3 ==> Animal
  Animal animal = Animal("lion", 20);
  animal.eat();
  animal.makeSound();
  Cat cat = Cat("molly", 2);
  cat.eat();
  cat.makeSound();
  Dog dog = Dog("Spike", 4);
  dog.eat();
  dog.makeSound();
  Bird bird = Bird("karoo", 3);
  bird.eat();
  bird.makeSound();
  //---------------------------------------//
  // Task 4 ==> Student
  Student student1 = Student(name: "medo", studentId: 6156, grade: 9);
  student1.displayDetails();
  Student student2 = Student(name: "samir", studentId: 6754, grade: 8);
  student2.grade = -9;
  student2.displayDetails();
  Student student3 = Student(name: "ali", studentId: 6564, grade: 9);
  student3.grade = 550;
  student3.displayDetails();

  //---------------------------------------//
  // Task 5 ==> Employee
  Manager manager = Manager(
    name: "Ahmed",
    employeeId: 101,
    salary: 15000,
    teamSize: 8,
  );
  print("Name: ${manager.name}");
  print("Employee ID: ${manager.employeeId}");
  print("Salary: ${manager.salary}");
  print("Team Size: ${manager.teamSize}");
  manager.displayRole();
  manager.salary = -1000;

  Developer dev1 = Developer(
    name: "Ali",
    employeeId: 201,
    salary: 10000,
    programmingLanguage: "Dart",
  );
  print("Name: ${dev1.name}");
  print("Employee ID: ${dev1.employeeId}");
  print("Salary: ${dev1.salary}");
  print("Programming Language: ${dev1.programmingLanguage}");
  dev1.displayRole();

  Developer dev2 = Developer(
    name: "Samir",
    employeeId: 202,
    salary: 12000,
    programmingLanguage: "Python",
  );
  print("Name: ${dev2.name}");
  print("Employee ID: ${dev2.employeeId}");
  print("Salary: ${dev2.salary}");
  print("Programming Language: ${dev2.programmingLanguage}");
  dev2.displayRole();
}
// git init
// git add README.md
// git commit -m "first commit"
// git branch -M main
// git remote add origin https://github.com/hamo-01/Eraasoft_Tasks.git
// git push -u origin main
