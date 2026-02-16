import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:library_system/features/authors/domain/usecase/get_author_books_count_use_case.dart';
import '../../domain/entity/author.dart';
import '../../domain/usecase/create_author_use_case.dart';
import '../../domain/usecase/get_authors_use_case.dart';

part 'author_state.dart';

@injectable
class AuthorCubit extends Cubit<AuthorState> {
  final GetAuthorsUseCase _getAuthorsUseCase;
  final CreateAuthorUseCase _createAuthorUseCase;
  final GetAuthorBooksCountUseCase _getAuthorBooksCountUseCase;
  AuthorCubit(
    this._getAuthorsUseCase,
    this._createAuthorUseCase,
    this._getAuthorBooksCountUseCase,
  ) : super(AuthorInitial());

  Future<void> loadAuthors() async {
    emit(AuthorLoading());

    try {
      final authors = await _getAuthorsUseCase.call();

      final Map<String, int> counts = {};

      for (final author in authors) {
        final count = await _getAuthorBooksCountUseCase.call(author.id);
        counts[author.id] = count;
      }

      emit(AuthorLoaded(authors, counts));
    } catch (e) {
      emit(AuthorError(e.toString()));
    }
  }

  Future<void> createAuthor(String name) async {
    try {
      await _createAuthorUseCase.call(name);
      loadAuthors();
    } catch (e) {
      emit(AuthorError(e.toString()));
    }
  }
}
