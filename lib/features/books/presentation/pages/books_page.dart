import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:library_system/config/router/app_route_config.dart';
import 'package:library_system/features/books/presentation/widgets/book_card.dart';
import 'package:library_system/features/books/presentation/widgets/loading_book_cards.dart';

import '../cubit/book_cubit.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library Catalog'),
        actions: [Icon(Icons.search)],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocBuilder<BookCubit, BookState>(
                builder: (context, state) {
                  if (state is BookLoading) {
                    return LoadingBookCards();
                  } else if (state is BookLoaded) {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: PageScrollPhysics(),
                      itemCount: state.books.length,
                      itemBuilder: (context, index) {
                        final book = state.books[index];
                        if (state.books.isEmpty) {
                          return Center(
                            child: Text(
                              'No books found. Please add some books.',
                            ),
                          );
                        }
                        return BookCard(book: book);
                      },
                    );
                  } else if (state is BookError) {
                    return Text('Error: ${state.message}');
                  }
                  return Container();
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(AppRouteConfig.createBook);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
