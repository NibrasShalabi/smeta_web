// features/estimator/presentation/widgets/estimator_section.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// قسم مرقّم داخل الحاسبة: دائرة رقم + عنوان + ملاحظة اختيارية + المحتوى.
class EstimatorSection extends StatelessWidget {
  final int number;
  final String title;
  final String? hint;
  final Widget child;
  const EstimatorSection({super.key, required this.number, required this.title, this.hint, required this.child});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 48),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.gold)),
              child: Text('$number', style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 14),
            Text(title, style: AppTextStyles.headlineAr.copyWith(fontSize: 22)),
            if (hint != null) ...[
              const Spacer(),
              Text(hint!, style: AppTextStyles.bodyAr.copyWith(fontSize: 12.5)),
            ],
          ]),
          const SizedBox(height: 20),
          child,
        ]),
      );
}
