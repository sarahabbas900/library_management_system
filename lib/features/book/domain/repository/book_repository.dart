import 'package:library_management_system/features/book/domain/entity/book.dart';

abstract class BookRepository {
  Future<List<Book>> getBooks();
  Future<void> addBook(String bookTitle, String authorId, int publishYear);
}
