import 'package:flutter/material.dart';

/// A global responsive helper class
/// to easily detect screen type and get width/height scaling.
class Responsive {
  final BuildContext context;
  final double width;
  final double height;

  Responsive(this.context)
      : width = MediaQuery.of(context).size.width,
        height = MediaQuery.of(context).size.height;

  /// Get responsive width
  double wp(double percent) => width * (percent / 100);

  /// Get responsive height
  double hp(double percent) => height * (percent / 100);

  /// Check if screen is mobile
  bool get isMobile => width < 650;

  /// Check if screen is tablet
  bool get isTablet => width >= 650 && width < 1100;

  /// Check if screen is desktop
  bool get isDesktop => width >= 1100;

  /// Font size that scales automatically
  double sp(double size) => size * (width / 375);
}
