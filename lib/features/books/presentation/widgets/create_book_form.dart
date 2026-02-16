import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_system/config/const/gap.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../authors/domain/entity/author.dart';
import '../cubit/book_cubit.dart';
import 'author_drop_down_field.dart';

class AddBookForm extends StatefulWidget {
  const AddBookForm({super.key});

  @override
  State<AddBookForm> createState() => _AddBookFormState();
}

class _AddBookFormState extends State<AddBookForm> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _yearController = TextEditingController();

  Author? selectedAuthor;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Book Title
          Text('Book Title *', style: AppTextStyles.bodyLarge()),
          Gap.h8,
          TextFormField(
            controller: _titleController,
            decoration: InputDecoration(
              hintText: 'e.g. The Great Gatsby',
              suffixIcon: Icon(Icons.menu_book_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Book title is required';
              }
              if (value.trim().length < 2) {
                return 'Title is too short';
              }
              return null;
            },
          ),
          Gap.h16,

          /// Published Year
          Text('Published Year *', style: AppTextStyles.bodyLarge()),
          Gap.h8,
          TextFormField(
            controller: _yearController,
            keyboardType: TextInputType.number,
            maxLength: 4,
            decoration: InputDecoration(
              hintText: 'YYYY',
              suffixIcon: Icon(Icons.calendar_today_outlined),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Published year is required';
              }
              if (value.length != 4) {
                return 'Year must be 4-digits';
              }

              final year = int.tryParse(value);
              final currentYear = DateTime.now().year;

              if (year == null) return 'Invalid year';
              if (year < 1000 || year > currentYear) {
                return 'Enter valid year';
              }

              return null;
            },
          ),
          Gap.h16,

          /// Author Selector
          Text('Author *', style: AppTextStyles.bodyLarge()),
          Gap.h8,
          AuthorDropdownField(
            onSelected: (author) {
              selectedAuthor = author;
            },
          ),
          Gap.h40,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                if (_formKey.currentState!.validate() &&
                    selectedAuthor != null) {
                  context
                      .read<BookCubit>()
                      .createBook(
                        title: _titleController.text,
                        publishedYear: int.parse(_yearController.text),
                        authorId: selectedAuthor!.id,
                        authorName: selectedAuthor!.name,
                      )
                      .then((_) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Book created successfully')),
                        );
                        Navigator.pop(context);
                      })
                      .catchError((error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to create book')),
                        );
                      });
                }
              },
              icon: Icon(Icons.save),
              label: Text('Save Book'),
            ),
          ),
        ],
      ),
    );
  }
}
