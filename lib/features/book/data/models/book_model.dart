import 'package:library_management_system/features/book/domain/entity/book.dart';

class BookModel extends Book {
  BookModel({
    required super.id,
    required super.title,
    required super.authorId,
    required super.publishYear,
    super.authorName,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'],
      title: json['title'],
      authorId: json['author_id'],
      publishYear: json['published_year'],
      authorName: json['authors']['author_name'],
    );
  }
}
