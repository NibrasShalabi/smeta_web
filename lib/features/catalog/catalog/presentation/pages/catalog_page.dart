// features/catalog/catalog/presentation/pages/catalog_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/constants/app_images.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/app_breakpoints.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/widgets/app_footer.dart';
import '../../../../../core/widgets/app_scaffold.dart';
import '../../../../../core/widgets/image_hero.dart';
import '../../application/catalog_filter_controller.dart';
import '../../domain/product.dart';
import '../widgets/catalog_toolbar.dart';
import '../widgets/product_card.dart';

/// صفحة كتالوج مشتركة للتأجير والبيع.
class CatalogPage extends ConsumerWidget {
  final ProductType type;
  const CatalogPage({super.key, required this.type});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final items = ref.watch(filteredProductsProvider(type));
    final rental = type == ProductType.rental;

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          ImageHero(
            image: AppImages.svcEquipment,
            title: rental ? l.rentalPageTitle : l.salesPageTitle,
            subtitle: rental ? l.rentalPageSubtitle : l.salesPageSubtitle,
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1280),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 70),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  CatalogToolbar(type: type, count: items.length),
                  const SizedBox(height: 24),
                  if (items.isEmpty)
                    _EmptyState(onReset: ref.read(catalogFilterControllerProvider(type).notifier).reset)
                  else
                    LayoutBuilder(builder: (_, c) {
                      final cols = AppBreakpoints.isMobile(c.maxWidth) ? 1 : AppBreakpoints.isTablet(c.maxWidth) ? 2 : 3;
                      final w = ((c.maxWidth - 24 * (cols - 1)) / cols).floorToDouble();
                      return Wrap(spacing: 24, runSpacing: 24, children: [for (final p in items) SizedBox(width: w, child: ProductCard(product: p))]);
                    }),
                ]),
              ),
            ),
          ),
          const AppFooter(),
        ]),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onReset;
  const _EmptyState({required this.onReset});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 70),
        child: Column(children: [
          const Icon(Icons.search_off_rounded, size: 52, color: AppColors.gold),
          const SizedBox(height: 16),
          Text(context.l10n.rentalNoResults, style: AppTextStyles.bodyAr.copyWith(fontSize: 15, color: AppColors.textPrimary)),
          const SizedBox(height: 20),
          AppButton.secondary(label: context.l10n.catalogClearFilters, onPressed: onReset),
        ]),
      );
}
