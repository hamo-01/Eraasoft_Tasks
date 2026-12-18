void main() {
  //Task 1 ==> List --Student Names

  List<String>? studentsName = ["Ali", "Ahmed", "Saqr", "Anas", "Reda"];
  studentsName.add("Magdy");
  studentsName.remove("Ali");
  print(studentsName);
  print(studentsName.length);
  print(studentsName.first);

  //Task 2 ==> Set--Unique Numbers
  Set<int>? uniqueNumbers = {10, 20, 30, 10, 40, 20};
  //Set never store duplicate value
  print(uniqueNumbers);
  if (uniqueNumbers.contains(30)) {
    print("Number 30 is found");
  }
  uniqueNumbers.remove(20);
  print(uniqueNumbers);

  //Task 3 ==> Map--Product prices
  Map<String, double>? productPrices = {
    "T.V": 1000.0,
    "Laptop": 2000.0,
    "iphone": 30000.0,
  };
  print(productPrices.keys);
  print(productPrices["Laptop"]);
  print(productPrices["Fridge"]);
  print(productPrices["Fridge"] ?? "0.0");

  //Task 4 ==> Function --Greeting function

  greetUser("mohamed");
  greetUser("Ramy");
  greetUser(null);

  // Task 5 ==> Function --Calculate Age Function
  print("The Age is ${calculateAge(2004)}");
  print("The Age is ${calculateAge(1777)}");
  print("The Age is ${calculateAge(null)}");
}

void greetUser(String? name) {
  if (name == null) {
    print("Hello, Guest");
  } else {
    print("Hello, $name");
  }
}

int calculateAge(int? birthYear) {
  int currentYear = 2026;
  if (birthYear == null) {
    return 0;
  } else {
    return currentYear - birthYear;
  }
}

// git init
// git add README.md
// git commit -m "first commit"
// git branch -M main
// git remote add origin https://github.com/hamo-01/Eraasoft_Tasks.git
// git push -u origin main
