import 'package:go_router/go_router.dart';
import '../../domain/models/unit_model.dart';
import '../../../home/domain/models/property_model.dart';
import '../pages/property_units_page.dart';
import '../pages/unit_details_page.dart';
import '../pages/add_unit_page.dart';

class UnitRoutes {
  static const String propertyUnitsPath = '/property-units';
  static const String unitDetailsPath = '/unit-details';
  static const String addUnitPath = '/add-unit';

  static List<GoRoute> routers() {
    return [
      GoRoute(
        path: propertyUnitsPath,
        builder: (context, state) {
          final property = state.extra as PropertyModel;
          return PropertyUnitsPage(property: property);
        },
      ),
      GoRoute(
        path: unitDetailsPath,
        builder: (context, state) {
          final unit = state.extra as UnitModel;
          return UnitDetailsPage(unit: unit);
        },
      ),
      GoRoute(
        path: addUnitPath,
        builder: (context, state) {
          final property = state.extra as PropertyModel;
          return AddUnitPage(property: property);
        },
      ),
    ];
  }
}
