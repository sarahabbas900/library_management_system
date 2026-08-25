import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/author/domain/useCases/add_author_use_case.dart';
import 'package:library_management_system/features/author/domain/useCases/get_author_use_case.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_state.dart';

@injectable
class AuthorCubit extends Cubit<AuthorState> {
  final GetAuthorUseCase _getAuthorUseCase;
  final AddAuthorUseCase _addAuthorUseCase;

  AuthorCubit({
    required this._getAuthorUseCase,
    required this._addAuthorUseCase,
  }) : super(AuthorInitial()) {
    getAuthors();
  }
  Future<void> getAuthors() async {
    emit(AuthorLoading());
    try {
      final authors = await _getAuthorUseCase();
      emit(AuthorLoaded(authors: authors));
    } catch (e) {
      emit(AuthorError(message: e.toString()));
    }
  }

  Future<void> addAuthor(String authorName) async {
    emit(AuthorLoading());
    try {
      await _addAuthorUseCase(authorName);
      await getAuthors();
    } catch (e) {
      emit(AuthorError(message: e.toString()));
    }
  }
}
