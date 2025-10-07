import 'dart:io';

void main() {
  stdout.write("Enter a day of the week: ");
  String day = stdin.readLineSync()!.toLowerCase();

  switch (day) {
    case 'monday':
    case 'tuesday':
    case 'wednesday':
    case 'thursday':
    case 'friday':
      print("Weekday");
      break;
    case 'saturday':
    case 'sunday':
      print("Weekend");
      break;
    default:
      print("Invalid day");
  }
}
