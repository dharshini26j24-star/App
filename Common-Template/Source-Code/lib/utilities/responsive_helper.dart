import 'package:flutter/widgets.dart';

class ResponsiveHelper {
  ResponsiveHelper._();

  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 1080;
  static const double maxContentWidth = 1180;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < tabletBreakpoint;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= tabletBreakpoint && width < desktopBreakpoint;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  static EdgeInsets pagePadding(BuildContext context) {
    if (isDesktop(context)) {
      return const EdgeInsets.symmetric(horizontal: 32, vertical: 24);
    }
    if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 20);
    }
    return const EdgeInsets.all(16);
  }

  static int gridCrossAxisCount(BuildContext context, {int maxColumns = 3}) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) return maxColumns;
    if (width >= tabletBreakpoint) return 2;
    return 1;
  }
}
