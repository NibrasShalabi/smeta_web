import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class AdminTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscure;
  final TextInputType? keyboardType;
  final int maxLines;
  const AdminTextField({super.key, required this.label, required this.controller, this.obscure = false, this.keyboardType, this.maxLines = 1});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    obscureText: obscure,
    keyboardType: keyboardType,
    maxLines: maxLines,
    style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: AppTextStyles.bodyAr.copyWith(color: AppColors.textSecondary, fontSize: 13),
      filled: true, fillColor: AppColors.navySurface,
      border: const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: AppColors.border)),
    ),
  );
}