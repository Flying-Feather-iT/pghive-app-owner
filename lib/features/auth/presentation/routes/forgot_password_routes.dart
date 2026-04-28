import 'package:go_router/go_router.dart';
import 'package:pghive/core/config/route_models/route_model.dart';
import 'package:pghive/features/auth/presentation/pages/forgot_password_page.dart';

class ForgotPasswordRoutes {
  static final route = RouteModel(
    name: 'ForgotPassword',
    path: '/forgot-password',
    isProtected: false,
  );

  static GoRoute router() {
    return GoRoute(
      name: route.name,
      path: route.path,
      builder: (context, state) {
        return const ForgotPasswordPage();
      },
    );
  }
}
