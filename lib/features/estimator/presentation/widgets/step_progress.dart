import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class StepProgress extends StatelessWidget {
  final int current;
  final int total;
  const StepProgress({super.key, required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      for (int i = 0; i < total; i++) ...[
        Expanded(
          child: Container(height: 3, color: i <= current ? AppColors.gold : AppColors.border),
        ),
        if (i < total - 1) const SizedBox(width: 8),
      ],
    ]);
  }
}