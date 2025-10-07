class Student {
  String name;
  int rollNo;
  double marks;

  Student(this.name, this.rollNo, this.marks);

  void displayDetails() {
    print("Name: $name");
    print("Roll No: $rollNo");
    print("Marks: $marks");
  }
}

void main() {
  Student s1 = Student("Anand", 101, 89.5);
  Student s2 = Student("Meera", 102, 92.0);

  s1.displayDetails();
  print("");
  s2.displayDetails();
}
