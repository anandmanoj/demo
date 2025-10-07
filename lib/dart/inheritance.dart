class Vehicle {
  void displayType() {
    print("This is a Vehicle");
  }
}

class Car extends Vehicle {
  @override
  void displayType() {
    print("This is a Car");
  }
}

class Bike extends Vehicle {
  @override
  void displayType() {
    print("This is a Bike");
  }
}

void main() {
  Vehicle v1 = Car();
  Vehicle v2 = Bike();

  v1.displayType();
  v2.displayType();
}
