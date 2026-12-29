// features/estimator/presentation/widgets/option_surface.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// سطح قابل للاختيار مشترك لكل بطاقات الحاسبة: حدود ذهبية + توهج عند الاختيار، ورفعة خفيفة بالهوفر.
class OptionSurface extends StatefulWidget {
  final bool selected;
  final VoidCallback onTap;
  final Widget child;
  final EdgeInsetsGeometry padding;
  const OptionSurface({super.key, required this.selected, required this.onTap, required this.child, this.padding = const EdgeInsets.all(16)});

  @override
  State<OptionSurface> createState() => _OptionSurfaceState();
}

class _OptionSurfaceState extends State<OptionSurface> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.selected;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hover && !s ? -3 : 0, 0),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: s ? AppColors.gold.withValues(alpha: .08) : AppColors.navySurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: s ? AppColors.gold : (_hover ? AppColors.gold.withValues(alpha: .4) : AppColors.border), width: s ? 1.5 : 1),
            boxShadow: s ? [BoxShadow(color: AppColors.gold.withValues(alpha: .15), blurRadius: 24)] : null,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
