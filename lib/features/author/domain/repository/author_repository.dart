import 'package:library_management_system/features/author/domain/entity/author.dart';

abstract class AuthorRepository {
  Future<List<Author>> getAuthors();
  Future<void> addAuthor(String authorName);
}
