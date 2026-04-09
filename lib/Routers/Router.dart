import 'package:go_router/go_router.dart';
import '../Feature/HomePage/HomePage.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'homepage',
      builder: (context, state) => const HomePage(),
    ),
  ],
);
