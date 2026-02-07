import 'package:go_router/go_router.dart';
import 'package:pghive/core/config/route_models/route_model.dart';
import 'package:pghive/features/auth/presentation/pages/signup_page.dart';

class SignupRoutes {
  static final route = RouteModel(
    name: 'Signup',
    path: '/signup',
    isProtected: false,
  );

  static GoRoute router() {
    return GoRoute(
      name: route.name,
      path: route.path,
      builder: (context, state) {
        return const SignupPage();
      },
    );
  }
}
