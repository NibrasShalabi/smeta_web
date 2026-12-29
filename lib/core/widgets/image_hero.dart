// core/widgets/image_hero.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_breakpoints.dart';

/// هيدر صفحة بصورة خلفية وتدرج أسود وعنوان. `child` اختياري تحت العنوان (أزرار، أرقام...).
class ImageHero extends StatelessWidget {
  final String image;
  final String title;
  final String? subtitle;
  final Widget? child;
  final double height;
  const ImageHero({super.key, required this.image, required this.title, this.subtitle, this.child, this.height = 380});

  @override
  Widget build(BuildContext context) {
    final mobile = AppBreakpoints.isMobile(MediaQuery.sizeOf(context).width);
    return SizedBox(
      height: mobile ? height * .8 : height,
      width: double.infinity,
      child: Stack(fit: StackFit.expand, children: [
        Image.asset(image, fit: BoxFit.cover, errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.navySurface)),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.navy.withValues(alpha: .35), AppColors.navy.withValues(alpha: .6), AppColors.navy],
              stops: const [0, .55, 1],
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.bottomStart,
          child: Padding(
            padding: EdgeInsets.fromLTRB(24, 0, 24, mobile ? 28 : 48),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(width: 56, height: 3, color: AppColors.gold),
                const SizedBox(height: 18),
                Text(title, style: AppTextStyles.headlineAr.copyWith(fontSize: mobile ? 30 : 42, height: 1.2)),
                if (subtitle != null) ...[
                  const SizedBox(height: 10),
                  Text(subtitle!, style: AppTextStyles.bodyAr.copyWith(fontSize: 15, color: AppColors.greyLight)),
                ],
                if (child != null) ...[const SizedBox(height: 22), child!],
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
