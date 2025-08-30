import 'package:bitcoin_back/ui/pages/home_page.dart';
import 'package:bitcoin_back/ui/pages/login_page.dart';
import 'package:go_router/go_router.dart';

import '../ui/pages/splash_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static final GoRouter config = GoRouter(
    routes: [
      GoRoute(path: splash, builder: (context, state) => SplashPage()),
      GoRoute(path: login, builder: (context, state) => LoginPage()),
      GoRoute(path: home, builder: (context, state) => HomePage()),
    ],
  );
}
