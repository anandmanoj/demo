//increase till n
import 'dart:io';
void main(){
  stdout.write("Enter N");
  int n= int.parse(stdin.readLineSync()!);
  int a=0;
  int b=1;
  for(int i=1;i<=n;i++){
    print(a);
    int next=a+b;
    a=b;
    b=next;
  }
}