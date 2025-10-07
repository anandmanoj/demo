import 'dart:io';

int sumOfEven(List<int> numbers) {
  int sum = 0;
  for (int num in numbers) {
    if (num % 2 == 0) {
      sum += num;
    }
  }
  return sum;
}

void main() {
  stdout.write("Enter how many numbers you want to input: ");
  int count = int.parse(stdin.readLineSync()!);

  List<int> numbers = [];

  for (int i = 0; i < count; i++) {
    stdout.write("Enter number ${i + 1}: ");
    int num = int.parse(stdin.readLineSync()!);
    numbers.add(num);
  }

  print("\nThe numbers you entered: $numbers");
  print("Sum of even numbers: ${sumOfEven(numbers)}");
}
