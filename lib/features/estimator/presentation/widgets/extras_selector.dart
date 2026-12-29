// features/estimator/presentation/widgets/extras_selector.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../admin/estimator_pricing/application/estimator_pricing_controller.dart';
import '../../application/estimator_controller.dart';
import '../../domain/estimator_types.dart';
import '../estimator_labels.dart';
import 'option_surface.dart';

class ExtrasSelector extends ConsumerWidget {
  const ExtrasSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final chosen = ref.watch(estimatorControllerProvider.select((s) => s.extras));
    final pricing = ref.watch(estimatorPricingControllerProvider);
    return LayoutBuilder(builder: (_, c) {
      final perRow = c.maxWidth < 520 ? 1 : 2;
      final w = (c.maxWidth - 12 * (perRow - 1)) / perRow;
      return Wrap(spacing: 12, runSpacing: 12, children: [
        for (final e in EstimatorExtra.values)
          SizedBox(
            width: w,
            child: OptionSurface(
              selected: chosen.contains(e),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              onTap: () => ref.read(estimatorControllerProvider.notifier).toggleExtra(e),
              child: Row(children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: chosen.contains(e) ? AppColors.gold : AppColors.navy,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(e.icon, size: 20, color: chosen.contains(e) ? AppColors.navy : AppColors.gold),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l.extraTitle(e), style: AppTextStyles.bodyAr.copyWith(fontSize: 14.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    Text('${usd.format(pricing.extra(e))}${l.unitSuffix(e.unit)}', textDirection: TextDirection.ltr,
                        style: AppTextStyles.bodyAr.copyWith(fontSize: 12)),
                  ]),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    chosen.contains(e) ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
                    key: ValueKey(chosen.contains(e)),
                    color: chosen.contains(e) ? AppColors.gold : AppColors.grey,
                  ),
                ),
              ]),
            ),
          ),
      ]);
    });
  }
}
