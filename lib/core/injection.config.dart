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
import 'package:library_management_system/core/injection.dart' as _i987;
import 'package:library_management_system/features/author/data/datasource/author_remote_data_source.dart'
    as _i752;
import 'package:library_management_system/features/author/data/repository/author_repository_imp.dart'
    as _i669;
import 'package:library_management_system/features/author/domain/repository/author_repository.dart'
    as _i1047;
import 'package:library_management_system/features/author/domain/useCases/add_author_use_case.dart'
    as _i118;
import 'package:library_management_system/features/author/domain/useCases/get_author_use_case.dart'
    as _i992;
import 'package:library_management_system/features/author/presentation/cubit/author_cubit.dart'
    as _i387;
import 'package:library_management_system/features/book/data/datasource/book_remote_data_source.dart'
    as _i1007;
import 'package:library_management_system/features/book/data/repository/book_repository_imp.dart'
    as _i25;
import 'package:library_management_system/features/book/domain/repository/book_repository.dart'
    as _i879;
import 'package:library_management_system/features/book/domain/usecase/add_book_use_case.dart'
    as _i521;
import 'package:library_management_system/features/book/domain/usecase/get_book_use_case.dart'
    as _i498;
import 'package:library_management_system/features/book/presentation/cubit/book_cubit.dart'
    as _i773;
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
    gh.factory<_i752.AuthorRemoteDataSource>(
      () => _i752.AuthorRemoteDataSource(
        supabaseClient: gh<_i454.SupabaseClient>(),
      ),
    );
    gh.factory<_i1007.BookRemoteDataSource>(
      () => _i1007.BookRemoteDataSource(
        supabaseClient: gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i879.BookRepository>(
      () => _i25.BookRepositoryImpl(
        bookRemoteDataSource: gh<_i1007.BookRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i1047.AuthorRepository>(
      () => _i669.AuthorRepositoryImp(
        remoteDataSource: gh<_i752.AuthorRemoteDataSource>(),
      ),
    );
    gh.factory<_i521.AddBookUseCase>(
      () => _i521.AddBookUseCase(bookRepository: gh<_i879.BookRepository>()),
    );
    gh.factory<_i498.GetBookUseCase>(
      () => _i498.GetBookUseCase(bookRepository: gh<_i879.BookRepository>()),
    );
    gh.factory<_i773.BookCubit>(
      () => _i773.BookCubit(
        getBookUseCase: gh<_i498.GetBookUseCase>(),
        addBookUseCase: gh<_i521.AddBookUseCase>(),
      ),
    );
    gh.factory<_i118.AddAuthorUseCase>(
      () => _i118.AddAuthorUseCase(
        authorRepository: gh<_i1047.AuthorRepository>(),
      ),
    );
    gh.factory<_i992.GetAuthorUseCase>(
      () => _i992.GetAuthorUseCase(repository: gh<_i1047.AuthorRepository>()),
    );
    gh.factory<_i387.AuthorCubit>(
      () => _i387.AuthorCubit(
        getAuthorUseCase: gh<_i992.GetAuthorUseCase>(),
        addAuthorUseCase: gh<_i118.AddAuthorUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i987.RegisterModule {}
