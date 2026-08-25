import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/author/domain/repository/author_repository.dart';

@injectable
class AddAuthorUseCase {
  final AuthorRepository authorRepository;

  AddAuthorUseCase({required this.authorRepository});

  Future<void> call(String authorName) async {
    return await authorRepository.addAuthor(authorName);
  }
}
