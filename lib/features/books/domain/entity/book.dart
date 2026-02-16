class Book {
  final String id;
  final String title;
  final int? publishedYear;
  final String authorId;
  final String? authorName;
  final DateTime createdAt;

  Book({
    required this.id,
    required this.title,
    this.publishedYear,
    required this.authorId,
    this.authorName,
    required this.createdAt,
  });
}
