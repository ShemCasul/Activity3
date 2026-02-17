import 'dart:io';

void main() {
  List<String> names = [];
  List<double> prices = [];
  List<int> stocks = [];

  // Sample products
  names.add("Laptop");
  prices.add(45000);
  stocks.add(10);
  
  names.add("Mouse");
  prices.add(500);
  stocks.add(25);
  
  names.add("Keyboard");
  prices.add(1200);
  stocks.add(15);

  print("\nINVENTORY SYSTEM");
  print("Welcome! Sample products are ready.");


  while (true) {
    print(" MENU ");
    print("1. Add Product");
    print("2. View Products");
    print("3. Sell Product");
    print("4. Exit");
    print("--------------------------");
    stdout.write("Enter choice: ");
    String choice = stdin.readLineSync()!;
    print("");

    // ADD PRODUCT
    if (choice == "1") {
      print(" ADD PRODUCT ");
      stdout.write("Enter product name: ");
      String name = stdin.readLineSync()!;
      stdout.write("Enter price: ");
      double price = double.parse(stdin.readLineSync()!);
      stdout.write("Enter quantity: ");
      int qty = int.parse(stdin.readLineSync()!);

      names.add(name);
      prices.add(price);
      stocks.add(qty);
      print("✅ Product added successfully!\n");
    }

    // VIEW PRODUCTS
    else if (choice == "2") {
      if (names.isEmpty) {
        print("No products available.\n");
      } else {
        print(" PRODUCT LIST ");
        for (int i = 0; i < names.length; i++) {
          print("${i+1}. ${names[i]} | Price: ₱${prices[i]} | Stock: ${stocks[i]}");
        }
        print("");
      }
    }

    // SELL PRODUCT
    else if (choice == "3") {
      if (names.isEmpty) {
        print("No products to sell.\n");
        continue;
      }

      print(" SELL PRODUCT ");
      stdout.write("Enter product name: ");
      String search = stdin.readLineSync()!;

      // Find product
      int index = -1;
      for (int i = 0; i < names.length; i++) {
        if (names[i].toLowerCase() == search.toLowerCase()) {
          index = i;
          break;
        }
      }

      if (index == -1) {
        print(" Product not found!\n");
        continue;
      }

      stdout.write("Enter quantity to sell: ");
      int sellQty = int.parse(stdin.readLineSync()!);

      if (stocks[index] >= sellQty) {
        stocks[index] -= sellQty;
        print("✅ Sold $sellQty ${names[index]}. Remaining stock: ${stocks[index]}\n");
      } else {
        print(" Insufficient stock! Only ${stocks[index]} left.\n");
      }
    }

  
    else if (choice == "4") {
      print("Thank you for using Inventory System. Goodbye!\n");
      break;
    }


    else {
      print(" Invalid choice. Please enter 1-4 only.\n");
    }
  }
}