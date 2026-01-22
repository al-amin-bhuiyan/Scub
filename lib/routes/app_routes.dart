
import 'package:go_router/go_router.dart';

import '../view/first_page_nav.dart';
import '../view/second_page_nav.dart';
import '../view/splash_screen.dart';
import 'app_path.dart';

class RoutePath {
  static final GoRouter router = GoRouter(
    initialLocation: AppPath.splash,
    routes: [
      GoRoute(
        path: AppPath.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppPath.firstPageNav,
        name: 'firstPageNav',
        builder: (context, state) => const FirstPageNav(),
      ),
      GoRoute(
        path: AppPath.secondPageNav,
        name: 'secondPageNav',
        builder: (context, state) => const SecondPageNav(),
      ),
    ],
  );
}
