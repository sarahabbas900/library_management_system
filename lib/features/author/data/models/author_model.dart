import 'package:library_management_system/features/author/domain/entity/author.dart';

class AuthorModel extends Author {
  AuthorModel({
    required super.id,
    required super.name,
    required super.bookCount,
  });
  factory AuthorModel.fromJson(Map<String, dynamic> json) {
    return AuthorModel(
      id: json['author_id'],
      name: json['author_name'],
      bookCount: json['num_of_book'],
    );
  }
}
