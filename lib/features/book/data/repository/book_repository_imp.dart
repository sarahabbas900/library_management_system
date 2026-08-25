import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/book/data/datasource/book_remote_data_source.dart';
import 'package:library_management_system/features/book/domain/entity/book.dart';
import 'package:library_management_system/features/book/domain/repository/book_repository.dart';

@LazySingleton(as: BookRepository)
class BookRepositoryImpl implements BookRepository {
  final BookRemoteDataSource bookRemoteDataSource;
  BookRepositoryImpl({required this.bookRemoteDataSource});

  @override
  Future<void> addBook(String bookTitle, String authorId, int publishYear) =>
      bookRemoteDataSource.addBook(bookTitle, authorId, publishYear);

  @override
  Future<List<Book>> getBooks() => bookRemoteDataSource.fetchBooks();
}
