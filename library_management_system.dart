void main() {
  Book book1 = Book(
    'The Great Gatsby',
    'F. Scott Fitzgerald',
    '978-0743273565',
    true,
  );
  Book book2 = Book(
    'To Kill a Mockingbird',
    'Harper Lee',
    '978-0061120084',
    true,
  );
  Member member1 = Member('John Doe', 'M001');

  Library library = Library();
  library.addBook(book1);
  library.addBook(book2);
  library.displaybooks();

  library.laonsBook(book1, member1);
  library.displaybooks();
}

class Book {
  String title;
  String author;
  String isbn;
  bool isAvailable;
  Book(this.title, this.author, this.isbn, this.isAvailable);
}

class Library {
  List<Book> books = [];
  List<Loan> loans = [];
  void addBook(Book book) {
    books.add(book);
  }

  void laonsBook(Book book, Member member) {
    if (book.isAvailable) {
      book.isAvailable = false;
      loans.add(Loan(book, member, DateTime.now()));
    } else {
      print('Book is not available for loan');
    }
  }

  void removeBook(String isbn) {
    books.removeWhere((book) => book.isbn == isbn);
  }

  void displaybooks() {
    // for (var book in books) {
    //   print(
    //     "Title: , ${book.title}: ${book.author}, ISBN: ${book.isbn}, Available: ${book.isAvailable}",
    //   );
    // }
    print('Available Books in the Library:');
    for (int i = 0; i < books.length; i++) {
      print(
        "Title: , ${books[i].title}: ${books[i].author}, ISBN: ${books[i].isbn}, Available: ${books[i].isAvailable}",
      );
    }
  }
}

class Member {
  String name;
  String memberId;
  Member(this.name, this.memberId);
}

class Loan {
  Book book;
  Member member;
  DateTime loanDate;
  DateTime? returnDate;
  Loan(this.book, this.member, this.loanDate, [this.returnDate]);
  void returnBook() {
    returnDate = DateTime.now();
    book.isAvailable = true;
  }
}
