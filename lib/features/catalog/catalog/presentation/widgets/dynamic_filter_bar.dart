import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

import '../../application/filter_categories_controller.dart';
import '../../application/catalog_filter_controller.dart';

class DynamicFilterBar extends ConsumerWidget {
  const DynamicFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final categories = ref.watch(filterCategoriesControllerProvider);
    final filter = ref.watch(catalogFilterControllerProvider);
    final controller = ref.read(catalogFilterControllerProvider.notifier);

    Widget chip(String label, bool selected, VoidCallback onTap) => ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      backgroundColor: AppColors.navy,
      selectedColor: AppColors.gold,
      labelStyle: AppTextStyles.bodyAr.copyWith(fontSize: 13, color: selected ? AppColors.navy : AppColors.textPrimary),
      shape: RoundedRectangleBorder(side: BorderSide(color: selected ? AppColors.gold : AppColors.border)),
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final cat in categories) ...[
          Text(cat.name, style: AppTextStyles.bodyAr.copyWith(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          Wrap(spacing: 10, runSpacing: 10, children: [
            chip(l.filterAll, filter.values[cat.id] == null, () => controller.setValue(cat.id, null)),
            for (final opt in cat.options) chip(opt, filter.values[cat.id] == opt, () => controller.setValue(cat.id, opt)),
          ]),
          const SizedBox(height: 24),
        ],
        Text('${l.filterPrice}: ${filter.priceRange.start.round()} - ${filter.priceRange.end.round()}', style: AppTextStyles.bodyAr.copyWith(fontSize: 13, color: AppColors.textSecondary)),
        RangeSlider(
          values: filter.priceRange, min: 0, max: 500, divisions: 50,
          activeColor: AppColors.gold, inactiveColor: AppColors.border,
          onChanged: controller.setPriceRange,
        ),
      ]),
    );
  }
}