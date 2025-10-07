import 'dart:io';

class Calculator {
  int add(int a, int b, [int? c]) {
    if (c != null) {
      return a + b + c;
    } else {
      return a + b;
    }
  }
}

void main() {
  Calculator calc = Calculator();

  stdout.write("Enter first number: ");
  int a = int.parse(stdin.readLineSync()!);

  stdout.write("Enter second number: ");
  int b = int.parse(stdin.readLineSync()!);

  stdout.write("Do you want to enter a third number? (yes/no): ");
  String? choice = stdin.readLineSync();

  if (choice!.toLowerCase() == 'yes') {
    stdout.write("Enter third number: ");
    int c = int.parse(stdin.readLineSync()!);
    print("Sum = ${calc.add(a, b, c)}");
  } else {
    print("Sum = ${calc.add(a, b)}");
  }
}
