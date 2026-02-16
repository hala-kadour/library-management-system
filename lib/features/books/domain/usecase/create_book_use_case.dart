import 'package:injectable/injectable.dart';
import 'package:library_system/core/usecases/use_case.dart';

import '../repository/book_repository.dart';

@injectable
class CreateBookUseCase extends UseCase<void, CreateBookParam> {
  final BookRepository _bookRepository;
  CreateBookUseCase(this._bookRepository);

  @override
  Future<void> call(CreateBookParam param) async {
    return _bookRepository.createBook(
      param.title,
      param.publishedYear,
      param.authorId,
      param.authorName,
    );
  }
}

class CreateBookParam {
  final String title;
  final String authorId;
  final String authorName;
  final int publishedYear;

  CreateBookParam({
    required this.title,
    required this.authorName,
    required this.publishedYear,
    required this.authorId,
  });
}
