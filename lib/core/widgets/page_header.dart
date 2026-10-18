// core/widgets/page_header.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class PageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  const PageHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 70),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Column(children: [
        Container(width: 56, height: 3, color: AppColors.gold),
        const SizedBox(height: 20),
        Text(title, style: AppTextStyles.headlineAr.copyWith(fontSize: 34)),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          Text(subtitle!, style: AppTextStyles.bodyAr.copyWith(fontSize: 15)),
        ],
      ]),
    );
  }
}