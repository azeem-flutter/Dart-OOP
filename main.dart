import 'encapsulation.dart';

void main() {
  Encapsulation person = Encapsulation('Alice', 30);

  // person._name = 'Bob'; its give error because _name is private and cannot be accessed directly outside the class
  // person._age = 25; // its give error because _age is private and cannot be accessed directly outside the class

  person.name = 'Charlie'; // Modifying the name using the setter
  person.age = 35; // Modifying the age using the setter
  person.displayInfo();
}
