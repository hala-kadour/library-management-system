import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_system/config/theme/app_colors.dart';
import 'package:library_system/config/theme/app_text_styles.dart';

import '../../../authors/domain/entity/author.dart';
import '../../../authors/presentation/cubit/author_cubit.dart';

class AuthorDropdownField extends StatefulWidget {
  final Function(Author) onSelected;
  final Author? initialValue;

  const AuthorDropdownField({
    super.key,
    required this.onSelected,
    this.initialValue,
  });

  @override
  State<AuthorDropdownField> createState() => _AuthorDropdownFieldState();
}

class _AuthorDropdownFieldState extends State<AuthorDropdownField> {
  Author? selectedAuthor;

  @override
  void initState() {
    super.initState();
    selectedAuthor = widget.initialValue;
    context.read<AuthorCubit>().loadAuthors();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthorCubit, AuthorState>(
      builder: (context, state) {
        if (state is AuthorLoading) {
          return _buildContainer(
            child: const Center(
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }

        if (state is AuthorLoaded) {
          return _buildContainer(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<Author>(
                value: selectedAuthor,
                hint: Text(
                  'Select an author',
                  style: AppTextStyles.textFieldHintStyle(
                    color: AppColors.textPrimary,
                  ),
                ),
                icon: Icon(
                  Icons.arrow_drop_down_circle,
                  color: AppColors.primaryDarkerShadeColor,
                ),
                isExpanded: true,
                items: [
                  ...state.authors.map(
                    (author) => DropdownMenuItem(
                      value: author,
                      child: Text(author.name),
                    ),
                  ),
                ],
                onChanged: (author) {
                  if (author == null) return;
                  setState(() => selectedAuthor = author);
                  widget.onSelected(author);
                },
              ),
            ),
          );
        }

        if (state is AuthorError) {
          return _buildContainer(
            child: Text(
              'Failed to load authors',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          );
        }

        return _buildContainer(child: const SizedBox());
      },
    );
  }

  Widget _buildContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }
}
