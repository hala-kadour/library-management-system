import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/author.dart';

class AuthorCard extends StatelessWidget {
  const AuthorCard({super.key, required this.author, required this.booksCount});
  final Author author;
  final int booksCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(author.name, style: AppTextStyles.titleMedium()),
        subtitle: Text('$booksCount books', style: AppTextStyles.bodyMedium()),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
