import 'package:go_router/go_router.dart';
import '../pages/login_page.dart';
import '../pages/signup_page.dart';

class AuthRoutes {
  static const String login = '/login';
  static const String signup = '/signup';

  static final List<GoRoute> routes = [
    GoRoute(path: login, builder: (context, state) => const LoginPage()),
    GoRoute(path: signup, builder: (context, state) => const SignupPage()),
  ];
}
