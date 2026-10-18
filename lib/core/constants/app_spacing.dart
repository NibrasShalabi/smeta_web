// core/constants/app_spacing.dart
import '../widgets/app_breakpoints.dart';

class AppSpacing {
  AppSpacing._();
  static double page(double width) =>
      AppBreakpoints.isMobile(width) ? 20 : (AppBreakpoints.isTablet(width) ? 32 : 24);
  static double sectionY(double width) =>
      AppBreakpoints.isMobile(width) ? 56 : (AppBreakpoints.isTablet(width) ? 80 : 90);
}