import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/author/data/datasource/author_remote_data_source.dart';
import 'package:library_management_system/features/author/domain/entity/author.dart';
import 'package:library_management_system/features/author/domain/repository/author_repository.dart';

@LazySingleton(as: AuthorRepository)
class AuthorRepositoryImp extends AuthorRepository {
  final AuthorRemoteDataSource remoteDataSource;
  AuthorRepositoryImp({required this.remoteDataSource});

  @override
  Future<void> addAuthor(String authorName) =>
      remoteDataSource.addAuthor(authorName);

  @override
  Future<List<Author>> getAuthors() => remoteDataSource.fetchAuthors();
}
