// Constructor in Dart is a special method that is used to initialize objects of a class. It is called when an object is created and can be used to set initial values for the object's properties. In Dart, you can define a constructor using the class name followed by parentheses. You can also use named parameters in the constructor for better readability.

void main() {
  Student student = Student(name: 'John  Doe', age: 20);
  // student.name = 'John Doe';
  // student.age = 20;
  student.name = 'John Dog';
  student.displayInfo();

  List<Student> students = [
    Student(name: 'Azeem', age: 25),
    Student(name: 'Ali', age: 30),
    Student(name: 'Age', age: 12),
  ];

  students.forEach((element) {
    print(element.name);
  });
}

class Student {
  String? name;
  int? age;
  Student({required this.name, required this.age});
  void displayInfo() {
    print('-------------------');
    print('Name: $name');
    print('Age: $age');
  }
}
