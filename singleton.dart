// Singleton pattern Design show that the class has only one instance and provide a global point of access to it.
class Singleton {
  static Singleton? singleton;
  String? userId = '123';
  Singleton._internal() {
    print('Singleton instance created');
  }

  static Singleton getInstance() {
    if (singleton == null) {
      singleton = Singleton._internal();
    }
    return singleton!;
  }

  static get instance {
    singleton ??= Singleton._internal();
    return singleton;
  }
}
