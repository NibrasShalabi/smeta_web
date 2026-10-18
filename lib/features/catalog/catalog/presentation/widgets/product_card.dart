import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/application/company_settings_controller.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/network_image_placeholder.dart';
import '../../../../cart/application/cart_controller.dart';
import '../../../../cart/domain/cart_entry.dart';
import '../../domain/product.dart';

class ProductCard extends ConsumerWidget {
  final Product product;
  final double width;
  const ProductCard({super.key, required this.product, required this.width});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final settings = ref.watch(companySettingsControllerProvider);
    final unit = product.type == ProductType.rental ? ' ${l.perDay}' : '';
    return SizedBox(
      width: width,
      child: Container(
        decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AspectRatio(aspectRatio: 1.3, child: NetworkImagePlaceholder(label: product.name)),
          const SizedBox(height: 14),
          Text(product.name, style: AppTextStyles.headlineAr.copyWith(fontSize: 17)),
          const SizedBox(height: 6),
          Text(product.description, style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
          const SizedBox(height: 14),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('${product.price.round()}$unit', style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontWeight: FontWeight.bold)),
            Row(children: [
              IconButton(
                icon: const Icon(Icons.add_shopping_cart, color: AppColors.gold, size: 20),
                tooltip: l.cartAddToCart,
                onPressed: () => ref.read(cartControllerProvider.notifier).add(CartEntry(name: product.name, price: product.price, priceUnit: unit, quantity: 1)),
              ),
              IconButton(
                icon: const Icon(Icons.chat, color: AppColors.success, size: 20),
                onPressed: () => launchUrl(Uri.parse('https://wa.me/${settings.whatsappNumber}?text=${Uri.encodeComponent(product.name)}')),
              ),
            ]),
          ]),
        ]),
      ),
    );
  }
}