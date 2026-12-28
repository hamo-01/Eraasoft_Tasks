// Task 1 ==> Banking System
class BankAccount {
  String _accountNumber;
  String _ownerName;
  double _balance;

  BankAccount(this._accountNumber, this._ownerName, this._balance);

  String get accountNumber => _accountNumber;
  String get ownerName => _ownerName;
  double get balance => _balance;

  set ownerName(String value) {
    _ownerName = value;
  }

  void deposit(double amount) {
    if (amount > 0) {
      _balance = _balance + amount;
    } else {
      print("Amount must be greater than zero");
    }
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print("Amount must be greater than zero");
    } else if (amount > _balance) {
      print("Insufficient balance");
    } else {
      _balance = _balance - amount;
    }
  }
}

class Bank {
  List<BankAccount> _accounts = [];

  void addAccount(BankAccount account) {
    _accounts.add(account);
  }

  BankAccount? findAccount(String accountNumber) {
    for (BankAccount acc in _accounts) {
      if (acc.accountNumber == accountNumber) {
        return acc;
      }
    }
    return null;
  }

  void transfer(String fromNumber, String toNumber, double amount) {
    BankAccount? fromAcc = findAccount(fromNumber);
    BankAccount? toAcc = findAccount(toNumber);

    if (fromAcc == null || toAcc == null) {
      print("Account not found");
      return;
    }
    if (amount <= 0) {
      print("Transfer amount must be greater than zero");
      return;
    }
    if (amount > fromAcc.balance) {
      print("Insufficient balance for transfer");
      return;
    }

    fromAcc.withdraw(amount);
    toAcc.deposit(amount);
  }

  void showAccounts() {
    for (BankAccount acc in _accounts) {
      print("${acc.accountNumber} - ${acc.ownerName}: ${acc.balance}");
    }
  }
}

// Task 2 ==> Library Management System
class Book {
  String title;
  String author;
  bool isAvailable;
  int overdueDays;

  Book(this.title, this.author, this.isAvailable, this.overdueDays);
}

class Member {
  String name;
  int id;

  Member(this.name, this.id);
}

class Library {
  List<Book> _books = [];
  double finePerDay;

  Library(this.finePerDay);

  void addBook(Book book) {
    _books.add(book);
  }

  void borrowBook(String title, Member member) {
    for (Book book in _books) {
      if (book.title == title) {
        if (book.isAvailable) {
          book.isAvailable = false;
          print("${member.name} borrowed ${book.title}");
        } else {
          print("${book.title} is not available");
        }
        return;
      }
    }
    print("Book not found");
  }

  void returnBook(String title) {
    for (Book book in _books) {
      if (book.title == title) {
        double fine = book.overdueDays * finePerDay;
        book.isAvailable = true;
        book.overdueDays = 0;
        print("Returned ${book.title}, fine: $fine");
        return;
      }
    }
    print("Book not found");
  }

  void searchBook(String title) {
    for (Book book in _books) {
      if (book.title == title) {
        print(
          "Found: ${book.title} by ${book.author} (Available: ${book.isAvailable})",
        );
        return;
      }
    }
    print("Book not found");
  }
}

// Task 3 ==> Vehicle Rental System
class Vehicle {
  String brand;
  double dailyPrice;
  bool isRented;

  Vehicle(this.brand, this.dailyPrice, this.isRented);

  double calculateCost(int days, bool withInsurance) {
    double total = dailyPrice * days;
    if (withInsurance) {
      total = total + (50 * days);
    }
    return total;
  }

  void rentVehicle() {
    if (isRented) {
      print("$brand is already rented");
    } else {
      isRented = true;
      print("$brand rented");
    }
  }

  void returnVehicle() {
    isRented = false;
    print("$brand returned");
  }
}

class Car extends Vehicle {
  int doors;

  Car(super.brand, super.dailyPrice, super.isRented, this.doors);

  @override
  double calculateCost(int days, bool withInsurance) {
    double total = (dailyPrice * days) + 100;
    if (withInsurance) {
      total = total + (50 * days);
    }
    return total;
  }
}

class Motorcycle extends Vehicle {
  bool hasHelmet;

  Motorcycle(super.brand, super.dailyPrice, super.isRented, this.hasHelmet);

  @override
  double calculateCost(int days, bool withInsurance) {
    double total = dailyPrice * days * 0.8;
    if (withInsurance) {
      total = total + (20 * days);
    }
    return total;
  }
}

class Truck extends Vehicle {
  double capacityTons;

  Truck(super.brand, super.dailyPrice, super.isRented, this.capacityTons);

  @override
  double calculateCost(int days, bool withInsurance) {
    double total = (dailyPrice * days) + (capacityTons * 30 * days);
    if (withInsurance) {
      total = total + (80 * days);
    }
    return total;
  }
}

// Task 4 ==> E-Commerce Shopping System
class Product {
  String name;
  double price;
  int _stock;

  Product(this.name, this.price, this._stock);

  int get stock => _stock;

  set stock(int value) {
    if (value >= 0) {
      _stock = value;
    } else {
      print("Stock can't be negative");
    }
  }
}

class CartItem {
  Product product;
  int quantity;

  CartItem(this.product, this.quantity);
}

class ShoppingCart {
  List<CartItem> _items = [];

  void addItem(Product product, int quantity) {
    if (quantity <= 0 || quantity > product.stock) {
      print("Invalid quantity for ${product.name}");
      return;
    }
    _items.add(CartItem(product, quantity));
  }

  void removeItem(String productName) {
    for (int i = 0; i < _items.length; i++) {
      if (_items[i].product.name == productName) {
        _items.removeAt(i);
        return;
      }
    }
  }

  double getTotal() {
    double total = 0;
    for (CartItem item in _items) {
      total = total + (item.product.price * item.quantity);
    }
    return total;
  }

  void checkout(
    double discountPercent,
    String paymentMethod,
    bool paymentSuccess,
  ) {
    if (!paymentSuccess) {
      print("Payment failed via $paymentMethod");
      return;
    }

    double total = getTotal();
    double finalPrice = total - (total * discountPercent / 100);

    for (CartItem item in _items) {
      item.product.stock = item.product.stock - item.quantity;
    }

    _items.clear();
    print("Paid $finalPrice via $paymentMethod");
  }
}
