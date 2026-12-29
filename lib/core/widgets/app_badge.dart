// core/widgets/app_badge.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// شارة صغيرة مدوّرة: ذهبية (`filled`) أو داكنة شفافة.
class AppBadge extends StatelessWidget {
  final String label;
  final bool filled;
  const AppBadge(this.label, {super.key, this.filled = false});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: filled ? AppColors.gold : AppColors.navy.withValues(alpha: .7),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: filled ? AppColors.gold : AppColors.textPrimary.withValues(alpha: .18)),
        ),
        child: Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 11.5, fontWeight: FontWeight.bold, color: filled ? AppColors.navy : AppColors.textPrimary)),
      );
}
