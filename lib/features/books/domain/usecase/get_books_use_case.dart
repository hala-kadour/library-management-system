import 'package:injectable/injectable.dart';

import '../../../../core/usecases/no_param_use_case.dart';
import '../entity/book.dart';
import '../repository/book_repository.dart';

@injectable
class GetBooksUseCase extends NoParamUseCase<Future<List<Book>>> {
  final BookRepository _bookRepository;
  GetBooksUseCase(this._bookRepository);

  @override
  Future<List<Book>> call() async {
    return _bookRepository.getBooks();
  }
}
