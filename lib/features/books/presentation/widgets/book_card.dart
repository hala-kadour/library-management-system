import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/book.dart';

class BookCard extends StatelessWidget {
  const BookCard({super.key, required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
        side: BorderSide(color: Theme.of(context).primaryColor, width: 1.0),
      ),
      child: ListTile(
        title: Text(book.title, style: AppTextStyles.titleLarge()),
        subtitle: Text('${book.authorName}', style: AppTextStyles.bodyLarge()),
        trailing: Card.filled(
          color: Color(0xFFF9FAFB),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
            child: Text(
              book.publishedYear.toString(),
              style: AppTextStyles.bodyMedium(),
            ),
          ),
        ),
      ),
    );
  }
}
