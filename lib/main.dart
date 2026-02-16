import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_system/config/router/app_router.dart';
import 'package:library_system/config/theme/app_theme.dart';
import 'package:library_system/core/injection/injection.dart';
import 'package:library_system/features/authors/presentation/cubit/author_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config/const/app_env.dart';
import 'features/books/presentation/cubit/book_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await AppEnv.init();
  await Supabase.initialize(url: AppEnv.baseUrl, anonKey: AppEnv.annonKey);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<AuthorCubit>()..loadAuthors()),
        BlocProvider(create: (context) => getIt<BookCubit>()..fetchBooks()),
      ],
      child: MaterialApp.router(
        title: 'Library System',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.getAppTheme(),
        routerConfig: AppRouter().router,
      ),
    );
  }
}
