import 'package:go_router/go_router.dart';
import '../pages/edit_profile_page.dart';

class ProfileRoutes {
  static const String profilePath = '/profile';
  static const String editProfilePath = '/edit-profile';

  static GoRoute router() {
    return GoRoute(
      path: editProfilePath,
      builder: (context, state) => const EditProfilePage(),
    );
  }
}
