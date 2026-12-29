import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/app_badge.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/money.dart';
import '../../../../cart/application/cart_controller.dart';
import '../../../../cart/domain/cart_entry.dart';
import '../../domain/product.dart';
import 'product_visuals.dart';

class ProductCard extends ConsumerStatefulWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  ConsumerState<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends ConsumerState<ProductCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = widget.product;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: () => context.go(p.route),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.navySurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _hover ? AppColors.gold.withValues(alpha: .5) : AppColors.border),
            boxShadow: _hover ? [BoxShadow(color: AppColors.gold.withValues(alpha: .1), blurRadius: 30)] : null,
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(fit: StackFit.expand, children: [
                AnimatedScale(scale: _hover ? 1.05 : 1, duration: const Duration(milliseconds: 400), child: ProductImage(product: p)),
                PositionedDirectional(top: 12, start: 12, child: AppBadge(l.typeBadge(p.type), filled: true)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (p.filterValues.isNotEmpty) ...[
                  Wrap(spacing: 6, runSpacing: 6, children: [for (final v in p.filterValues.values) AppBadge(v)]),
                  const SizedBox(height: 12),
                ],
                Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyles.headlineAr.copyWith(fontSize: 19)),
                const SizedBox(height: 6),
                Text(p.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTextStyles.bodyAr.copyWith(fontSize: 13, height: 1.6)),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(
                    child: Text.rich(TextSpan(children: [
                      TextSpan(text: usd.format(p.price), style: AppTextStyles.headlineAr.copyWith(fontSize: 22, color: AppColors.gold)),
                      TextSpan(text: ' ${l.unit(p.type)}', style: AppTextStyles.bodyAr.copyWith(fontSize: 12.5)),
                    ])),
                  ),
                  IconButton.filled(
                    tooltip: l.cartAddToCart,
                    style: IconButton.styleFrom(backgroundColor: AppColors.gold, foregroundColor: AppColors.navy, shape: const RoundedRectangleBorder()),
                    onPressed: () {
                      ref.read(cartControllerProvider.notifier).add(CartEntry(name: p.name, price: p.price, priceUnit: l.unit(p.type), quantity: 1));
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.cartAdded)));
                    },
                    icon: const Icon(Icons.add_shopping_cart_rounded, size: 19),
                  ),
                  const SizedBox(width: 8),
                  InquiryButton(message: p.name),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
