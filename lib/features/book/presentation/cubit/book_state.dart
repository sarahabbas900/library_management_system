import 'package:library_management_system/features/book/domain/entity/book.dart';

abstract class BookState {}

class BookInitial extends BookState {}

class BookLoading extends BookState {}

class BookLoaded extends BookState {
  final List<Book> books;
  BookLoaded({required this.books});
}

class BookSuccess extends BookState {}

class BookError extends BookState {
  final String message;
  BookError({required this.message});
}
