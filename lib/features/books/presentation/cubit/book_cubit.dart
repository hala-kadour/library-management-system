import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entity/book.dart';
import '../../domain/usecase/create_book_use_case.dart';
import '../../domain/usecase/get_books_use_case.dart';

part 'book_state.dart';

@injectable
class BookCubit extends Cubit<BookState> {
  final GetBooksUseCase _getBooksUseCase;
  final CreateBookUseCase _createBookUseCase;
  BookCubit(this._getBooksUseCase, this._createBookUseCase)
    : super(BookInitial());

  Future<void> fetchBooks() async {
    emit(BookLoading());
    try {
      final books = await _getBooksUseCase.call();
      emit(BookLoaded(books));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }

  Future<void> createBook({
    required String title,
    required int publishedYear,
    required String authorId,
    required String authorName,
  }) async {
    try {
      await _createBookUseCase.call(
        CreateBookParam(
          title: title,
          publishedYear: publishedYear,
          authorId: authorId,
          authorName: authorName,
        ),
      );
      fetchBooks();
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }
}
