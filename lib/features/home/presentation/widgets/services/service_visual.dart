// features/home/presentation/widgets/services/service_visual.dart
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/blur_switcher.dart';

/// صورة الخدمة بتبديل blur وزوم بطيء (Ken Burns) وتدرج سفلي للشريط.
class ServiceVisual extends StatelessWidget {
  final String image;
  final String label;
  const ServiceVisual({super.key, required this.image, required this.label});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(fit: StackFit.expand, children: [
          BlurSwitcher(
            duration: const Duration(milliseconds: 800),
            child: _KenBurnsImage(key: ValueKey(image), image: image, label: label),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, AppColors.navy.withValues(alpha: .9)],
                stops: const [.5, 1],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.gold.withValues(alpha: .25)),
            ),
          ),
        ]),
      );
}

class _KenBurnsImage extends StatelessWidget {
  final String image;
  final String label;
  const _KenBurnsImage({super.key, required this.image, required this.label});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 1, end: 1.08),
        duration: const Duration(seconds: 9),
        curve: Curves.easeOut,
        builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
        child: Image.asset(
          image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          errorBuilder: (_, _, _) => ColoredBox(
            color: AppColors.navySurface,
            child: Center(child: Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 13))),
          ),
        ),
      );
}
