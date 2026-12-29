// features/catalog/catalog/presentation/pages/product_detail_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/app_badge.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/money.dart';
import '../../../../../core/widgets/app_breakpoints.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../../core/widgets/app_footer.dart';
import '../../../../../core/widgets/app_scaffold.dart';
import '../../../../cart/application/cart_controller.dart';
import '../../../../cart/domain/cart_entry.dart';
import '../../application/filter_categories_controller.dart';
import '../../application/products_controller.dart';
import '../../domain/product.dart';
import '../widgets/product_visuals.dart';

class ProductDetailPage extends ConsumerStatefulWidget {
  final String id;
  const ProductDetailPage({super.key, required this.id});

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  int _qty = 1, _days = 1;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = ref.watch(productsControllerProvider).where((e) => e.id == widget.id).firstOrNull;
    if (p == null) {
      return AppScaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(l.catalogNotFound, style: AppTextStyles.headlineAr.copyWith(fontSize: 22)),
            const SizedBox(height: 20),
            AppButton.secondary(label: l.catalogBack, onPressed: () => context.go('/rental')),
          ]),
        ),
      );
    }
    final rental = p.type == ProductType.rental;
    final categories = ref.watch(filterCategoriesControllerProvider);
    final total = p.price * _qty * (rental ? _days : 1);

    final image = ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: AspectRatio(aspectRatio: 4 / 3, child: ProductImage(product: p)),
    );
    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      AppBadge(l.typeBadge(p.type), filled: true),
      const SizedBox(height: 16),
      Text(p.name, style: AppTextStyles.headlineAr.copyWith(fontSize: 34, height: 1.2)),
      const SizedBox(height: 12),
      Text.rich(TextSpan(children: [
        TextSpan(text: usd.format(p.price), style: AppTextStyles.headlineAr.copyWith(fontSize: 30, color: AppColors.gold)),
        TextSpan(text: ' ${l.unit(p.type)}', style: AppTextStyles.bodyAr.copyWith(fontSize: 14)),
      ])),
      const SizedBox(height: 20),
      Text(p.description, style: AppTextStyles.bodyAr.copyWith(fontSize: 15, height: 1.8)),
      if (p.filterValues.isNotEmpty) ...[
        const SizedBox(height: 24),
        Text(l.catalogSpecs, style: AppTextStyles.headlineAr.copyWith(fontSize: 18)),
        const SizedBox(height: 10),
        for (final e in p.filterValues.entries)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
            child: Row(children: [
              Expanded(child: Text(categories.where((c) => c.id == e.key).firstOrNull?.name ?? e.key, style: AppTextStyles.bodyAr.copyWith(fontSize: 13.5))),
              Text(e.value, style: AppTextStyles.bodyAr.copyWith(fontSize: 14, color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
            ]),
          ),
      ],
      const SizedBox(height: 28),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: AppColors.navySurface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.gold.withValues(alpha: .3))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _Counter(label: l.catalogQuantity, value: _qty, onChanged: (v) => setState(() => _qty = v)),
          if (rental) ...[const SizedBox(height: 12), _Counter(label: l.catalogDays, value: _days, max: 365, onChanged: (v) => setState(() => _days = v))],
          const Divider(color: AppColors.border, height: 32),
          Row(children: [
            Expanded(child: Text(l.cartTotal, style: AppTextStyles.bodyAr.copyWith(fontSize: 14))),
            Text(usd.format(total), textDirection: TextDirection.ltr, style: AppTextStyles.headlineAr.copyWith(fontSize: 26, color: AppColors.gold)),
          ]),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(
              child: AppButton.primary(
                label: l.cartAddToCart,
                onPressed: () {
                  ref.read(cartControllerProvider.notifier).add(CartEntry(name: p.name, price: p.price, priceUnit: l.unit(p.type), quantity: _qty, days: rental ? _days : 1));
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(l.cartAdded),
                    action: SnackBarAction(label: l.cartPageTitle, textColor: AppColors.gold, onPressed: () => context.go('/cart')),
                  ));
                },
              ),
            ),
            const SizedBox(width: 10),
            InquiryButton(message: '${p.name} × $_qty${rental ? ' × $_days ${l.cartDays}' : ''}'),
          ]),
        ]),
      ),
    ]);

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 70),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  TextButton.icon(
                    onPressed: () => context.go(rental ? '/rental' : '/sales'),
                    icon: const Icon(Icons.arrow_back_rounded, size: 18, color: AppColors.gold),
                    label: Text(rental ? l.rentalPageTitle : l.salesPageTitle, style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold)),
                  ),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (_, c) => AppBreakpoints.isDesktop(c.maxWidth)
                        ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: image), const SizedBox(width: 48), Expanded(child: info)])
                        : Column(children: [image, const SizedBox(height: 28), info]),
                  ),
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

class _Counter extends StatelessWidget {
  final String label;
  final int value, max;
  final ValueChanged<int> onChanged;
  const _Counter({required this.label, required this.value, required this.onChanged, this.max = 99});

  @override
  Widget build(BuildContext context) {
    Widget btn(IconData i, bool on, int v) => IconButton(
          onPressed: on ? () => onChanged(v) : null,
          icon: Icon(i, size: 18),
          color: AppColors.gold,
          disabledColor: AppColors.border,
          style: IconButton.styleFrom(side: BorderSide(color: on ? AppColors.gold : AppColors.border)),
        );
    return Row(children: [
      Expanded(child: Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 14, color: AppColors.textPrimary))),
      btn(Icons.remove_rounded, value > 1, value - 1),
      SizedBox(width: 48, child: Text('$value', textAlign: TextAlign.center, style: AppTextStyles.headlineAr.copyWith(fontSize: 20, color: AppColors.gold))),
      btn(Icons.add_rounded, value < max, value + 1),
    ]);
  }
}
