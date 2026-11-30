import 'package:go_router/go_router.dart';
import '../../data/models/city.dart';
import '../../features/details/details_page.dart';
import '../../features/home/home_page.dart';
import '../../features/saved/saved_page.dart';
import '../../features/search/search_page.dart';
import '../../features/shared/main_shell.dart';

final router = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => MainShell(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/home', builder: (_, __) => const HomePage()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/search', builder: (_, __) => const SearchPage()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/saved', builder: (_, __) => const SavedPage()),
        ]),
      ],
    ),
    GoRoute(
      path: '/details',
      builder: (_, state) => DetailsPage(city: state.extra as City),
    ),
  ],
);
