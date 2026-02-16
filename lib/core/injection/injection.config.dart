// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:library_system/core/injection/injection.dart' as _i670;
import 'package:library_system/features/authors/data/datasource/author_remote_data_source.dart'
    as _i497;
import 'package:library_system/features/authors/data/repository/author_repository_impl.dart'
    as _i508;
import 'package:library_system/features/authors/domain/repository/author_repository.dart'
    as _i992;
import 'package:library_system/features/authors/domain/usecase/create_author_use_case.dart'
    as _i274;
import 'package:library_system/features/authors/domain/usecase/get_author_books_count_use_case.dart'
    as _i688;
import 'package:library_system/features/authors/domain/usecase/get_authors_use_case.dart'
    as _i1039;
import 'package:library_system/features/authors/presentation/cubit/author_cubit.dart'
    as _i722;
import 'package:library_system/features/books/data/datasource/book_remote_data_source.dart'
    as _i591;
import 'package:library_system/features/books/data/repository/book_repository_impl.dart'
    as _i1057;
import 'package:library_system/features/books/domain/repository/book_repository.dart'
    as _i208;
import 'package:library_system/features/books/domain/usecase/create_book_use_case.dart'
    as _i279;
import 'package:library_system/features/books/domain/usecase/get_books_use_case.dart'
    as _i949;
import 'package:library_system/features/books/presentation/cubit/book_cubit.dart'
    as _i973;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i454.SupabaseClient>(() => registerModule.supabaseClient);
    gh.factory<_i497.AuthorRemoteDataSource>(
      () => _i497.AuthorRemoteDataSource(gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i591.BookRemoteDataSource>(
      () => _i591.BookRemoteDataSource(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i208.BookRepository>(
      () => _i1057.BookRepositoryImpl(gh<_i591.BookRemoteDataSource>()),
    );
    gh.factory<_i279.CreateBookUseCase>(
      () => _i279.CreateBookUseCase(gh<_i208.BookRepository>()),
    );
    gh.factory<_i949.GetBooksUseCase>(
      () => _i949.GetBooksUseCase(gh<_i208.BookRepository>()),
    );
    gh.factory<_i973.BookCubit>(
      () => _i973.BookCubit(
        gh<_i949.GetBooksUseCase>(),
        gh<_i279.CreateBookUseCase>(),
      ),
    );
    gh.lazySingleton<_i992.AuthorRepository>(
      () => _i508.AuthorRepositoryImpl(gh<_i497.AuthorRemoteDataSource>()),
    );
    gh.factory<_i274.CreateAuthorUseCase>(
      () => _i274.CreateAuthorUseCase(gh<_i992.AuthorRepository>()),
    );
    gh.factory<_i1039.GetAuthorsUseCase>(
      () => _i1039.GetAuthorsUseCase(gh<_i992.AuthorRepository>()),
    );
    gh.factory<_i688.GetAuthorBooksCountUseCase>(
      () => _i688.GetAuthorBooksCountUseCase(gh<_i992.AuthorRepository>()),
    );
    gh.factory<_i722.AuthorCubit>(
      () => _i722.AuthorCubit(
        gh<_i1039.GetAuthorsUseCase>(),
        gh<_i274.CreateAuthorUseCase>(),
        gh<_i688.GetAuthorBooksCountUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i670.RegisterModule {}
