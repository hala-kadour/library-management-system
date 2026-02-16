import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_system/features/authors/presentation/widgets/add_author_dialog.dart';
import 'package:library_system/features/authors/presentation/widgets/author_card.dart';
import 'package:library_system/features/authors/presentation/widgets/loading_author_cards.dart';

import '../cubit/author_cubit.dart';

class AuthorsPage extends StatelessWidget {
  const AuthorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Authors'),
        actions: [Icon(Icons.search)],
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(
          start: 16.0,
          end: 16.0,
          top: 8.0,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocBuilder<AuthorCubit, AuthorState>(
                builder: (context, state) {
                  if (state is AuthorLoading) {
                    return LoadingAuthorCards();
                  } else if (state is AuthorLoaded) {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: PageScrollPhysics(),
                      itemCount: state.authors.length,
                      itemBuilder: (context, index) {
                        final author = state.authors[index];
                        final count = state.booksCount[author.id] ?? 0;
                        if (state.authors.isEmpty) {
                          return Center(
                            child: Text(
                              'No authors found. Please add some authors.',
                            ),
                          );
                        }
                        return AuthorCard(author: author, booksCount: count);
                      },
                    );
                  } else if (state is AuthorError) {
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
          showAddAuthorDialog(context).then((newAuthorName) {
            if (newAuthorName != null && newAuthorName.isNotEmpty) {
              context
                  .read<AuthorCubit>()
                  .createAuthor(newAuthorName)
                  .then((_) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Author created successfully')),
                    );
                  })
                  .catchError((error) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to create author')),
                    );
                  });
              ;
            }
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
