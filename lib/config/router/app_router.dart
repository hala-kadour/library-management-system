import 'package:go_router/go_router.dart';
import '../../features/authors/presentation/pages/authors_page.dart';
import '../../features/books/presentation/pages/books_page.dart';
import '../../features/books/presentation/pages/create_book_page.dart';
import '../../features/root_page.dart';
import 'app_route_config.dart';

class AppRouter {
  GoRouter router = GoRouter(
    initialLocation: '/authors',
    routes: [
      // MAIN APP PAGES
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => RootPage(shell: shell),
        branches: [
          // Authors Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRouteConfig.authors,
                path: '/authors',
                builder: (context, state) => const AuthorsPage(),
              ),
            ],
          ),
          // Books Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRouteConfig.books,
                path: '/books',
                builder: (context, state) => const BooksPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        name: AppRouteConfig.createBook,
        path: '/books/create',
        builder: (context, state) => const CreateBookPage(),
      ),
    ],
  );
}
