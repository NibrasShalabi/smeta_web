// features/estimator/presentation/widgets/type_selector.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../application/estimator_controller.dart';
import '../../domain/estimator_types.dart';
import '../estimator_labels.dart';
import 'option_surface.dart';

class TypeSelector extends ConsumerWidget {
  const TypeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final selected = ref.watch(estimatorControllerProvider.select((s) => s.type));
    return LayoutBuilder(builder: (_, c) {
      final perRow = c.maxWidth < 520 ? 1 : 3;
      final w = (c.maxWidth - 16 * (perRow - 1)) / perRow;
      return Wrap(spacing: 16, runSpacing: 16, children: [
        for (final t in BuildingType.values)
          SizedBox(
            width: w,
            child: OptionSurface(
              selected: t == selected,
              padding: const EdgeInsets.all(10),
              onTap: () => ref.read(estimatorControllerProvider.notifier).setType(t),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: Image.asset(t.image, fit: BoxFit.cover, errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.navySurface2)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(6, 14, 6, 6),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l.typeTitle(t), style: AppTextStyles.headlineAr.copyWith(fontSize: 19, color: t == selected ? AppColors.goldLight : null)),
                    const SizedBox(height: 4),
                    Text(l.typeDesc(t), style: AppTextStyles.bodyAr.copyWith(fontSize: 12.5)),
                    const SizedBox(height: 8),
                    Text('${t.minFloors}–${t.maxFloors} ${l.estFloorsUnit}',
                        style: AppTextStyles.bodyAr.copyWith(fontSize: 12, color: AppColors.gold)),
                  ]),
                ),
              ]),
            ),
          ),
      ]);
    });
  }
}
