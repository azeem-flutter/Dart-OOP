//Encapsulation is the process of binding data (variables) and methods (functions) together inside a class and restricting direct access to the internal data to protect it from misuse.

//In simple words:

//Encapsulation = Data Hiding + Controlled Access

//Encapsulation hides:

//❌ Storage details

//❌ Validation logic

//❌ Internal structure

//Encapsulation exposes:

//✅ Public interface (API of the class)

//Getter & Setter are the public interface.
class Encapsulation {
  String _name;
  int _age;

  int get age => _age; // Getter for age
  set age(int value) {
    if (value >= 0) {
      _age = value; // Setter for age with validation
    } else {
      print('Age cannot be negative');
    }
  }

  String get name => _name; // Getter for name
  set name(String value) {
    if (value.isNotEmpty) {
      _name = value; // Setter for name with validation
    } else {
      print('Name cannot be empty');
    }
  }

  Encapsulation(this._name, this._age);

  // Method to display the information of the object
  void displayInfo() {
    print('Name: $_name, Age: $_age');
  }
}
