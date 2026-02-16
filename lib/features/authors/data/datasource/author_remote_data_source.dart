import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/author_model.dart';

@injectable
class AuthorRemoteDataSource {
  final SupabaseClient _client;
  final String _tableName = 'authors';

  AuthorRemoteDataSource(this._client);

  Future<List<AuthorModel>> fetchAuthors() async {
    final response = await _client.from(_tableName).select();
    return (response as List)
        .map((json) => AuthorModel.fromJson(json))
        .toList();
  }

  Future<void> addAuthor(String name) async {
    await _client.from(_tableName).insert({'name': name});
  }

  Future<int> getAuthorBooksCount(String authorId) async {
    final response = await _client
        .from(_tableName)
        .select('id, books(id)')
        .eq('id', authorId)
        .maybeSingle();

    if (response == null) return 0;
    final books = response['books'] as List?;
    return books?.length ?? 0;
  }
}
