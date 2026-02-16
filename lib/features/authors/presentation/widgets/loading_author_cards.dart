import 'package:flutter/material.dart';
import 'package:library_system/features/authors/domain/entity/author.dart';
import 'package:library_system/features/authors/presentation/widgets/author_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingAuthorCards extends StatefulWidget {
  const LoadingAuthorCards({super.key});

  @override
  State<LoadingAuthorCards> createState() => _LoadingAuthorCardsState();
}

class _LoadingAuthorCardsState extends State<LoadingAuthorCards> {
  final List<Author> _fakeData = List.filled(
    8,
    Author(id: "id", name: "name", createdAt: DateTime.now()),
  );
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: _fakeData.length,
        itemBuilder: (context, index) =>
            AuthorCard(author: _fakeData[index], booksCount: 0),
      ),
    );
  }
}
