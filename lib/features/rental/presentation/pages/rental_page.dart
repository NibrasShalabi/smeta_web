import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../catalog/catalog/application/catalog_filter_controller.dart';
import '../../../catalog/catalog/application/products_controller.dart';
import '../../../catalog/catalog/domain/product.dart';
import '../../../catalog/catalog/presentation/widgets/dynamic_filter_bar.dart';
import '../../../catalog/catalog/presentation/widgets/product_card.dart';

class RentalPage extends ConsumerWidget {
  const RentalPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final filter = ref.watch(catalogFilterControllerProvider);
    final rentalProducts = ref.watch(productsControllerProvider).where((p) => p.type == ProductType.rental);

    final filtered = rentalProducts.where((p) {
      final priceMatch = p.price >= filter.priceRange.start && p.price <= filter.priceRange.end;
      final filtersMatch = filter.values.entries.every((e) => p.filterValues[e.key] == e.value);
      return priceMatch && filtersMatch;
    }).toList();

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          PageHeader(title: l.rentalPageTitle, subtitle: l.rentalPageSubtitle),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 50),
            child: LayoutBuilder(builder: (_, c) {
              final isMobile = AppBreakpoints.isMobile(c.maxWidth);
              final sidebar = const SizedBox(width: 260, child: DynamicFilterBar());
              final grid = filtered.isEmpty
                  ? Padding(padding: const EdgeInsets.symmetric(vertical: 60), child: Text(l.rentalNoResults, style: AppTextStyles.bodyAr.copyWith(fontSize: 14)))
                  : Wrap(spacing: 20, runSpacing: 20, children: [for (final p in filtered) ProductCard(product: p, width: isMobile ? c.maxWidth : (c.maxWidth - 260 - 40) / 3 - 14)]);
              return isMobile
                  ? Column(children: [const DynamicFilterBar(), const SizedBox(height: 30), grid])
                  : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [sidebar, const SizedBox(width: 40), Expanded(child: grid)]);
            }),
          ),
          const AppFooter(),
        ]),
      ),
    );
  }
}