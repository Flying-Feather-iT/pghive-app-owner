import 'package:flutter/material.dart';
import 'package:pghive/utils/texts.dart';

class Paddings {
  Paddings._();

  /// content padding for country code and mobile field
  /// ```
  /// static const contentPadding = EdgeInsets.symmetric(
  /// horizontal: 10.0,
  /// vertical: 11.0,
  /// );
  /// ```
  static const contentPadding = EdgeInsets.symmetric(
    horizontal: 10.0,
    vertical: 11.0,
  );

  // Scroll paddding login Screen
  static loginScrollPadding(context, {double factor = 1}) => EdgeInsets.only(
    bottom:
        MediaQuery.of(context).viewInsets.bottom +
        Texts.mobileField!.fontSize! * 4 * factor * 2.5,
  );
}
