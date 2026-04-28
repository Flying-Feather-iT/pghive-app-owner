import 'package:go_router/go_router.dart';
import 'package:pghive/core/config/route_models/route_model.dart';
import 'package:pghive/features/home/presentation/pages/property_details_page.dart';

class PropertyDetailsRoutes {
  static final route = RouteModel(
    name: 'PropertyDetails',
    path: '/property-details/:id',
    isProtected: true,
  );

  static GoRoute router() {
    return GoRoute(
      name: route.name,
      path: route.path,
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '0';
        return PropertyDetailsPage(propertyId: int.parse(id));
      },
    );
  }
}
