import 'package:pghive/themes/colors.dart';
import 'package:pghive/themes/themes.dart';

class Texts {
  Texts._();

  // mobile field texts
  static final mobileField = Themes.buildLightTextTheme().bodyLarge?.copyWith(
    color: AppColors.black.withValues(alpha: 0.6),
  );
}
