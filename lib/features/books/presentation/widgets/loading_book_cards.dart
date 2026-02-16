import 'package:flutter/material.dart';
import 'package:library_system/features/books/domain/entity/book.dart';
import 'package:library_system/features/books/presentation/widgets/book_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingBookCards extends StatefulWidget {
  const LoadingBookCards({super.key});

  @override
  State<LoadingBookCards> createState() => _LoadingBookCardsState();
}

class _LoadingBookCardsState extends State<LoadingBookCards> {
  final List<Book> _fakeData = List.filled(
    8,
    Book(
      id: "id",
      title: "title",
      publishedYear: 2020,
      authorId: "authorId",
      authorName: "name",
      createdAt: DateTime.now(),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: _fakeData.length,
        itemBuilder: (context, index) => BookCard(book: _fakeData[index]),
      ),
    );
  }
}
