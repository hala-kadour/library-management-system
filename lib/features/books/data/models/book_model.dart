import '../../domain/entity/book.dart';

class BookModel extends Book {
  BookModel({
    required super.id,
    required super.title,
    required super.authorId,
    super.authorName,
    super.publishedYear,
    required super.createdAt,
  });
  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'],
      title: json['title'],
      authorId: json['author_id'],
      authorName: json['author_name'],
      publishedYear: json['published_year'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
