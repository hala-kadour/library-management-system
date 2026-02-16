part of 'book_cubit.dart';

abstract class BookState {}

final class BookInitial extends BookState {}

final class BookLoading extends BookState {}

final class BookLoaded extends BookState {
  final List<Book> books;

  BookLoaded(this.books);
}

final class BookError extends BookState {
  final String message;

  BookError(this.message);
}
