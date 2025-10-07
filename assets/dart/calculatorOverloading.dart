class Calculator {
  void add(int a, int b, [int? c]) {
    if (c != null) {
      print("Sum of three numbers: ${a + b + c}");
    } else {
      print("Sum of two numbers: ${a + b}");
    }
  }
}

void main() {
  Calculator calc = Calculator();
  calc.add(5, 10);
  calc.add(2, 4, 6);
}
