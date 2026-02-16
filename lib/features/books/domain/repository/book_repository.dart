import '../entity/book.dart';

abstract class BookRepository {
  Future<List<Book>> getBooks();
  Future<void> createBook(
    String title,
    int publishedYear,
    String authorId,
    String authorName,
  );
}
