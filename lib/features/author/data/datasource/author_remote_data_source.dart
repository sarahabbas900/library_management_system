import 'package:injectable/injectable.dart';
import 'package:library_management_system/features/author/data/models/author_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@injectable
class AuthorRemoteDataSource {
  final SupabaseClient supabaseClient;
  AuthorRemoteDataSource({required this.supabaseClient});
  Future<List<AuthorModel>> fetchAuthors() async {
    final response = await supabaseClient.from('authors').select();

    return (response as List)
        .map((author) => AuthorModel.fromJson(author))
        .toList();
  }

  Future<void> addAuthor(String authorName) async {
    await supabaseClient.from('authors').insert({'author_name': authorName});
  }
}
