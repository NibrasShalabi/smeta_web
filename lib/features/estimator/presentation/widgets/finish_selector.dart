// features/estimator/presentation/widgets/finish_selector.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../application/estimator_controller.dart';
import '../../domain/estimator_types.dart';
import '../estimator_labels.dart';
import 'option_surface.dart';

class FinishSelector extends ConsumerWidget {
  const FinishSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final selected = ref.watch(estimatorControllerProvider.select((s) => s.finish));
    return LayoutBuilder(builder: (_, c) {
      final perRow = c.maxWidth < 620 ? 1 : 3;
      final w = (c.maxWidth - 16 * (perRow - 1)) / perRow;
      return Wrap(spacing: 16, runSpacing: 16, children: [
        for (final f in FinishLevel.values)
          SizedBox(
            width: w,
            child: OptionSurface(
              selected: f == selected,
              padding: const EdgeInsets.all(20),
              onTap: () => ref.read(estimatorControllerProvider.notifier).setFinish(f),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(l.finishTitle(f), style: AppTextStyles.headlineAr.copyWith(fontSize: 19, color: f == selected ? AppColors.goldLight : null))),
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    for (var i = 0; i <= f.index; i++) const Icon(Icons.star_rounded, size: 14, color: AppColors.gold),
                  ]),
                ]),
                const SizedBox(height: 14),
                for (final item in l.finishItems(f))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Padding(padding: EdgeInsets.only(top: 3), child: Icon(Icons.check_rounded, size: 15, color: AppColors.gold)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(item, style: AppTextStyles.bodyAr.copyWith(fontSize: 13, height: 1.5))),
                    ]),
                  ),
              ]),
            ),
          ),
      ]);
    });
  }
}
