class Book {
  final String id;
  final String title;
  final String authorId;
  final int publishYear;
  final String? authorName;

  Book({
    required this.id,
    required this.title,
    required this.authorId,
    required this.publishYear,
    this.authorName,
  });
}
