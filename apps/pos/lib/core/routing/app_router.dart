import 'package:go_router/go_router.dart';
import 'package:pos/presentation/bootstrap/app_startup.dart';

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const AppStartup(),
      ),
    ],
  );
}
