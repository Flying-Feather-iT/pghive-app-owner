import 'package:go_router/go_router.dart';
import 'package:pghive/core/config/route_models/route_model.dart';
import 'package:pghive/features/home/presentation/pages/home_page.dart';

class HomeRoutes {
  static final route = RouteModel(
    name: 'Home',
    path: '/home',
    isProtected: true, // Only accessible if authenticated
  );

  static GoRoute router() {
    return GoRoute(
      name: route.name,
      path: route.path,
      builder: (context, state) {
        return const HomePage();
      },
    );
  }
}
