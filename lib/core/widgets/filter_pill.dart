// core/widgets/filter_pill.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// زر فلتر مدوّر. `subtle` لفلتر ثانوي (تعبئة شفافة بدل الذهبي الكامل).
class FilterPill extends StatelessWidget {
  final String label;
  final bool selected, subtle;
  final VoidCallback onTap;
  const FilterPill(this.label, {super.key, required this.selected, required this.onTap, this.subtle = false});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: subtle ? 14 : 18, vertical: subtle ? 7 : 9),
            decoration: BoxDecoration(
              color: selected ? (subtle ? AppColors.gold.withValues(alpha: .12) : AppColors.gold) : AppColors.navySurface,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: selected ? AppColors.gold : AppColors.border),
            ),
            child: Text(label,
                style: AppTextStyles.bodyAr.copyWith(
                  fontSize: subtle ? 12.5 : 13.5,
                  fontWeight: FontWeight.bold,
                  color: selected ? (subtle ? AppColors.goldLight : AppColors.navy) : AppColors.textPrimary,
                )),
          ),
        ),
      );
}
