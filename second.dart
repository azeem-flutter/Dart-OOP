import 'singleton.dart';

class Second {
  Singleton singleton = Singleton.getInstance();
}

// In this code, we have a `Second` class that creates an instance of the `Singleton` class using the `getInstance()` method. This ensures that only one instance of the `Singleton` class is created and shared across the application. When we run the `main` function, it will print "Singleton instance created" only once, even if we create multiple instances of the `Second` class.
void main(List<String> args) {
  Second second = Second();
  Second second2 = Second();
  print(second2.singleton.userId);
}
