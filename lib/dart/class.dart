import 'dart:io';

class student{
  String name;
  int age;
  student(this.name,this.age);

void display(){
  print("name:$name");
  print("age:$age");
}
}
void main(){
  stdout.write("Enter the name:");
  String? name= stdin.readLineSync();

  stdout.write("Enter the age:");
 int age= int.parse(stdin.readLineSync()!);

  student s1=student(name!,age);

  s1.display();
  
}