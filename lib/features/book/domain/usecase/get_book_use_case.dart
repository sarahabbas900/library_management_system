import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/book/domain/entity/book.dart';
import 'package:library_management_system/features/book/domain/repository/book_repository.dart';

@injectable
class GetBookUseCase {
  final BookRepository bookRepository;

  GetBookUseCase({required this.bookRepository});

  Future<List<Book>> call() async {
    return await bookRepository.getBooks();
  }
}
