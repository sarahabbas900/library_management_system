import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/book/domain/usecase/add_book_use_case.dart';
import 'package:library_management_system/features/book/domain/usecase/get_book_use_case.dart';
import 'package:library_management_system/features/book/presentation/cubit/book_state.dart';

@injectable
class BookCubit extends Cubit<BookState> {
  final GetBookUseCase _getBookUseCase;
  final AddBookUseCase _addBookUseCase;

  BookCubit({required this._getBookUseCase, required this._addBookUseCase})
    : super(BookInitial()) {
    getBooks();
  }
  Future<void> getBooks() async {
    emit(BookLoading());
    try {
      final books = await _getBookUseCase();
      emit(BookLoaded(books: books));
    } catch (e) {
      emit(BookError(message: e.toString()));
    }
  }

  Future<void> addBook(
    String bookTitle,
    String authorId,
    int publishYear,
  ) async {
    emit(BookLoading());
    try {
      await _addBookUseCase(bookTitle, authorId, publishYear);
      await getBooks();
      emit(BookSuccess());
    } catch (e) {
      emit(BookError(message: e.toString()));
    }
  }
}
