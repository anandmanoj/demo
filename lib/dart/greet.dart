void greetUser({required String name, required int age}) {
  print("Hello $name, you are $age years old.");
}

void main() {
  greetUser(name: "Chetan", age: 22);
}
