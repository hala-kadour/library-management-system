import 'package:injectable/injectable.dart';

import '../../../../core/usecases/use_case.dart';
import '../repository/author_repository.dart';

@injectable
class CreateAuthorUseCase extends UseCase<Future<void>, String> {
  final AuthorRepository authorRepository;

  CreateAuthorUseCase(this.authorRepository);

  @override
  Future<void> call(String param) {
    return authorRepository.createAuthor(param);
  }
}
