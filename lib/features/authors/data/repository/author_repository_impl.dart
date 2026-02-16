import 'package:injectable/injectable.dart';

import '../../domain/entity/author.dart';
import '../../domain/repository/author_repository.dart';
import '../datasource/author_remote_data_source.dart';

@LazySingleton(as: AuthorRepository)
class AuthorRepositoryImpl implements AuthorRepository {
  final AuthorRemoteDataSource _remoteDataSource;

  AuthorRepositoryImpl(this._remoteDataSource);
  @override
  Future<void> createAuthor(String name) => _remoteDataSource.addAuthor(name);

  @override
  Future<List<Author>> getAuthors() => _remoteDataSource.fetchAuthors();

  @override
  Future<int> getAuthorBooksCount(String authorId) =>
      _remoteDataSource.getAuthorBooksCount(authorId);
}
