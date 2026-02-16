import 'package:injectable/injectable.dart';

import '../../../../core/usecases/use_case.dart';
import '../repository/author_repository.dart';

@injectable
class GetAuthorBooksCountUseCase extends UseCase<Future<int>, String> {
  final AuthorRepository _repository;

  GetAuthorBooksCountUseCase(this._repository);

  @override
  Future<int> call(String authorId) {
    return _repository.getAuthorBooksCount(authorId);
  }
}
