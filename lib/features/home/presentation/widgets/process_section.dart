// features/home/presentation/widgets/process_section.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/staggered_reveal.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final steps = [
      (l.step1Title, l.step1Desc), (l.step2Title, l.step2Desc), (l.step3Title, l.step3Desc),
      (l.step4Title, l.step4Desc), (l.step5Title, l.step5Desc), (l.step6Title, l.step6Desc),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(children: [
        SectionHeader(title: l.processTitle, subtitle: l.processSubtitle),
        const SizedBox(height: 50),
        LayoutBuilder(builder: (_, c) {
          final perRow = AppBreakpoints.isDesktop(c.maxWidth) ? 6 : AppBreakpoints.isTablet(c.maxWidth) ? 3 : 1;
          final width = (c.maxWidth / perRow).floorToDouble();
          return Wrap(runSpacing: 36, children: [
            for (var i = 0; i < steps.length; i++)
              SizedBox(width: width, child: _StepTile(number: i + 1, title: steps[i].$1, desc: steps[i].$2, isLast: (i + 1) % perRow == 0)),
          ]);
        }),
      ]),
    );
  }
}

class _StepTile extends StatelessWidget {
  final int number;
  final String title, desc;
  final bool isLast;
  const _StepTile({required this.number, required this.title, required this.desc, required this.isLast});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 20),
        child: StaggeredReveal(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text(number.toString().padLeft(2, '0'),
                  style: AppTextStyles.headlineAr.copyWith(color: AppColors.gold, fontSize: 26)),
              const SizedBox(width: 12),
              if (!isLast) Expanded(child: Container(height: 1, color: AppColors.gold.withValues(alpha: .3))),
            ]),
            const SizedBox(height: 16),
            Text(title, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(desc, style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
          ]),
        ]),
      );
}
