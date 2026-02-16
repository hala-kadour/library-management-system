import 'package:injectable/injectable.dart';
import 'package:library_system/features/books/data/models/book_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@injectable
class BookRemoteDataSource {
  final SupabaseClient _client;
  final String _tableName = 'books';

  BookRemoteDataSource(this._client);

  Future<List<BookModel>> fetchBooks() async {
    final response = await _client.from(_tableName).select();
    return (response as List).map((json) => BookModel.fromJson(json)).toList();
  }

  Future<void> createBook(
    String title,
    int publishedYear,
    String authorId,
    String authorName,
  ) async {
    await _client.from(_tableName).insert({
      'title': title,
      'published_year': publishedYear,
      'author_id': authorId,
      'author_name': authorName,
    });
  }
}
