import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/application/company_settings_controller.dart';

class StatsSection extends ConsumerWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(companySettingsControllerProvider);
    final stats = [(s.projectsCount, l.statsProjects), (s.yearsExperience, l.statsYears), (s.engineersCount, l.statsEngineers), (s.satisfactionPercent, l.statsSatisfaction)];
    return Container(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(children: [
        for (final stat in stats)
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 44),
              decoration: BoxDecoration(border: Border(right: BorderSide(color: stats.last == stat ? Colors.transparent : AppColors.border))),
              child: Column(children: [
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 0, end: stat.$1),
                  duration: const Duration(milliseconds: 1200),
                  builder: (_, v, __) => Text('+$v', style: AppTextStyles.headlineAr.copyWith(fontSize: 38, color: AppColors.gold)),
                ),
                const SizedBox(height: 6),
                Text(stat.$2, style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
              ]),
            ),
          ),
      ]),
    );
  }
}