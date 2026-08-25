import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/book/data/models/book_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@injectable
class BookRemoteDataSource {
  final SupabaseClient supabaseClient;
  BookRemoteDataSource({required this.supabaseClient});

  Future<List<BookModel>> fetchBooks() async {
    final response = await supabaseClient.from('books').select('''
          id,
          title,
          published_year,
          author_id,
          authors ( author_name )  
        ''');

    return (response as List).map((book) => BookModel.fromJson(book)).toList();
  }

  Future<void> addBook(String title, String authorId, int publishYear) async {
    await supabaseClient.from('books').insert({
      'title': title,
      'author_id': authorId,
      'published_year': publishYear,
    });
  }
}
