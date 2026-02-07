import 'package:go_router/go_router.dart';
import 'package:pghive/core/config/route_models/route_model.dart';
import 'package:pghive/features/splash/presentation/pages/splash_page.dart';

class SplashRoutes {
  static final route = RouteModel(
    name: 'Splash',
    path: '/',
    isProtected: false,
  );

  static GoRoute router() {
    return GoRoute(
      name: route.name,
      path: route.path,
      builder: (context, state) {
        return const SplashPage();
      },
    );
  }
}
