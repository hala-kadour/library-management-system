import '../../domain/entity/author.dart';

class AuthorModel extends Author {
  AuthorModel({
    required super.id,
    required super.name,
    required super.createdAt,
  });

  factory AuthorModel.fromJson(Map<String, dynamic> json) {
    return AuthorModel(
      id: json['id'],
      name: json['name'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
