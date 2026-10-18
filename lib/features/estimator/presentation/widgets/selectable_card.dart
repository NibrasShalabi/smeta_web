import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SelectableCard extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const SelectableCard({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.navySurface,
          border: Border.all(color: selected ? AppColors.gold : AppColors.border, width: selected ? 2 : 1),
        ),
        alignment: Alignment.center,
        child: Text(label, style: AppTextStyles.bodyAr.copyWith(
            color: selected ? AppColors.gold : AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 15)),
      ),
    );
  }
}