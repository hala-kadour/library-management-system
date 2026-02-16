import '../entity/author.dart';

abstract class AuthorRepository {
  Future<void> createAuthor(String name);
  Future<List<Author>> getAuthors();
  Future<int> getAuthorBooksCount(String authorId);
}
