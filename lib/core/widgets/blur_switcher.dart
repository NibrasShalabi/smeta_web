// core/widgets/blur_switcher.dart
import 'dart:ui';
import 'package:flutter/material.dart';

/// تبديل محتوى بتأثير blur + fade + scale. غيّر `key` الـ child لتشغيل الانتقال.
/// المحتوى الخارج ما بيستقبل لمس/ماوس لحتى ما يأثر على الحالة الجديدة.
class BlurSwitcher extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final double maxBlur;
  final AlignmentGeometry alignment;
  const BlurSwitcher({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 650),
    this.maxBlur = 14,
    this.alignment = Alignment.topCenter,
  });

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: duration,
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        layoutBuilder: (current, previous) => Stack(
          fit: StackFit.passthrough,
          alignment: alignment,
          children: [
            for (final p in previous) IgnorePointer(child: p),
            if (current != null) current,
          ],
        ),
        transitionBuilder: (child, anim) => AnimatedBuilder(
          animation: anim,
          child: child,
          builder: (_, c) {
            final t = anim.value;
            final sigma = (1 - t) * maxBlur;
            return Opacity(
              opacity: t,
              child: Transform.scale(
                scale: 0.97 + 0.03 * t,
                child: sigma < 0.1 ? c : ImageFiltered(imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma), child: c),
              ),
            );
          },
        ),
        child: child,
      );
}
