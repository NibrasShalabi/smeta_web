// features/catalog/catalog/presentation/widgets/catalog_toolbar.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/filter_pill.dart';
import '../../application/catalog_filter_controller.dart';
import '../../application/filter_categories_controller.dart';
import '../../domain/product.dart';

/// بحث + ترتيب + عدد النتائج + فلاتر كـ chips.
class CatalogToolbar extends ConsumerWidget {
  final ProductType type;
  final int count;
  const CatalogToolbar({super.key, required this.type, required this.count});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final filter = ref.watch(catalogFilterControllerProvider(type));
    final c = ref.read(catalogFilterControllerProvider(type).notifier);
    final categories = ref.watch(filterCategoriesControllerProvider);
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border));

    final search = TextField(
      onChanged: c.setQuery,
      style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary),
      decoration: InputDecoration(
        hintText: l.catalogSearchHint,
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.grey),
        isDense: true,
        filled: true,
        fillColor: AppColors.navySurface,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(borderSide: const BorderSide(color: AppColors.gold)),
      ),
    );
    final sort = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(color: AppColors.navySurface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<CatalogSort>(
          value: filter.sort,
          dropdownColor: AppColors.navySurface,
          icon: const Icon(Icons.swap_vert_rounded, color: AppColors.gold),
          style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontSize: 13.5),
          items: [
            DropdownMenuItem(value: CatalogSort.newest, child: Text(l.catalogSortNewest)),
            DropdownMenuItem(value: CatalogSort.priceLow, child: Text(l.catalogSortPriceLow)),
            DropdownMenuItem(value: CatalogSort.priceHigh, child: Text(l.catalogSortPriceHigh)),
          ],
          onChanged: (s) => c.setSort(s!),
        ),
      ),
    );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      LayoutBuilder(
        builder: (_, box) => box.maxWidth < 600
            ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [search, const SizedBox(height: 12), sort])
            : Row(children: [Expanded(child: search), const SizedBox(width: 12), sort]),
      ),
      const SizedBox(height: 18),
      for (final cat in categories)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              Text('${cat.name}:', style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
              const SizedBox(width: 10),
              FilterPill(l.filterAll, selected: filter.values[cat.id] == null, onTap: () => c.setValue(cat.id, null)),
              for (final o in cat.options) FilterPill(o, selected: filter.values[cat.id] == o, onTap: () => c.setValue(cat.id, o)),
            ]),
          ),
        ),
      const SizedBox(height: 6),
      Row(children: [
        Text(l.catalogResults(count), style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
        const Spacer(),
        if (filter.isActive)
          TextButton.icon(
            onPressed: c.reset,
            icon: const Icon(Icons.close_rounded, size: 16, color: AppColors.gold),
            label: Text(l.catalogClearFilters, style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontSize: 13)),
          ),
      ]),
    ]);
  }
}
