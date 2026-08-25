import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/book/domain/repository/book_repository.dart';

@injectable
class AddBookUseCase {
  final BookRepository bookRepository;

  AddBookUseCase({required this.bookRepository});
  Future<void> call(String bookTitle, String authorId, int publishYear) async {
    return await bookRepository.addBook(bookTitle, authorId, publishYear);
  }
}
