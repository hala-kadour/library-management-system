import 'package:injectable/injectable.dart';

import '../../../../core/usecases/no_param_use_case.dart';
import '../entity/author.dart';
import '../repository/author_repository.dart';

@injectable
class GetAuthorsUseCase extends NoParamUseCase<Future<List<Author>>> {
  final AuthorRepository authorRepository;

  GetAuthorsUseCase(this.authorRepository);
  @override
  Future<List<Author>> call() {
    return authorRepository.getAuthors();
  }
}
