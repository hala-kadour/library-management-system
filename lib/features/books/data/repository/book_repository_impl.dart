import 'package:injectable/injectable.dart';
import 'package:library_system/features/books/domain/entity/book.dart';

import '../../domain/repository/book_repository.dart';
import '../datasource/book_remote_data_source.dart';

@LazySingleton(as: BookRepository)
class BookRepositoryImpl implements BookRepository {
  final BookRemoteDataSource _remoteDataSource;

  BookRepositoryImpl(this._remoteDataSource);

  @override
  Future<void> createBook(
    String title,
    int publishedYear,
    String authorId,
    String authorName,
  ) => _remoteDataSource.createBook(title, publishedYear, authorId, authorName);

  @override
  Future<List<Book>> getBooks() => _remoteDataSource.fetchBooks();
}
