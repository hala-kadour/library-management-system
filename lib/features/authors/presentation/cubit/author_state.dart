part of 'author_cubit.dart';

abstract class AuthorState {}

class AuthorInitial extends AuthorState {}

class AuthorLoading extends AuthorState {}

class AuthorLoaded extends AuthorState {
  final List<Author> authors;
  final Map<String, int> booksCount;

  AuthorLoaded(this.authors, this.booksCount);
}

class AuthorError extends AuthorState {
  final String message;
  AuthorError(this.message);
}
