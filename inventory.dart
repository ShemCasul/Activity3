import 'dart:io';

void main() {
  List<String> names = [];
  List<double> prices = [];
  List<int> quantities = [];

  while (true) {
    print('\n===== INVENTORY MENU =====');
    print('1. Add Product');
    print('2. View Products');
    print('3. Sell Product');
    print('4. Exit');
    stdout.write('Enter choice: ');
    String choice = stdin.readLineSync()!;

    if (choice == '1') {
      stdout.write('Product name: ');
      String name = stdin.readLineSync()!;
      stdout.write('Price: ');
      double price = double.parse(stdin.readLineSync()!);
      stdout.write('Quantity: ');
      int qty = int.parse(stdin.readLineSync()!);

      names.add(name);
      prices.add(price);
      quantities.add(qty);
      print('✅ Product added!');
    }
    else if (choice == '2') {
      if (names.isEmpty) {
        print('No products yet.');
      } else {
        print('\n--- PRODUCT LIST ---');
        for (int i = 0; i < names.length; i++) {
          print('${i+1}. ${names[i]} - ₱${prices[i]} - Stock: ${quantities[i]}');
        }
      }
    }
    else if (choice == '3') {
      if (names.isEmpty) {
        print('No products to sell.');
        continue;
      }

      stdout.write('Product name to sell: ');
      String search = stdin.readLineSync()!;

      int? index;
      for (int i = 0; i < names.length; i++) {
        if (names[i].toLowerCase() == search.toLowerCase()) {
          index = i;
          break;
        }
      }

      if (index == null) {
        print('Product not found.');
        continue;
      }

      stdout.write('Quantity to sell: ');
      int sellQty = int.parse(stdin.readLineSync()!);

      if (quantities[index] >= sellQty) {
        quantities[index] -= sellQty;
        print('✅ Sold $sellQty. Remaining: ${quantities[index]}');
      } else {
        print('❌ Insufficient stock! Only ${quantities[index]} left.');
      }
    }
    else if (choice == '4') {
      print('Goodbye!');
      break;
    }
    else {
      print('Invalid choice. Try again.');
    }
  }
}