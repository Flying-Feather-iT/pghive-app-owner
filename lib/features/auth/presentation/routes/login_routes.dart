import 'package:go_router/go_router.dart';
import 'package:pghive/core/config/route_models/route_model.dart';
import 'package:pghive/features/auth/presentation/pages/login_page.dart';

class LoginRoutes {
  static final route = RouteModel(
    name: 'Login',
    path: '/login',
    isProtected: false,
  );

  static GoRoute router() {
    return GoRoute(
      name: route.name,
      path: route.path,
      builder: (context, state) {
        return const LoginPage();
      },
    );
  }
}
