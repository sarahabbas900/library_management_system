import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/author/domain/entity/author.dart';
import 'package:library_management_system/features/author/domain/repository/author_repository.dart';

@injectable
class GetAuthorUseCase {
  final AuthorRepository repository;
  GetAuthorUseCase({required this.repository});
  Future<List<Author>> call() async {
    return await repository.getAuthors();
  }
}
