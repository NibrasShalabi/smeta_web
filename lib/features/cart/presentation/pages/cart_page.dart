import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/cart_item_tile.dart';
import '../../application/cart_controller.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/application/company_settings_controller.dart';
import '../../../../core/utils/money.dart';
class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final entries = ref.watch(cartControllerProvider);
    final controller = ref.read(cartControllerProvider.notifier);
    final settings = ref.watch(companySettingsControllerProvider);

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            PageHeader(title: l.cartPageTitle),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 50),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: entries.isEmpty
                    ? Column(
                        children: [
                          Text(
                            l.cartEmpty,
                            style: AppTextStyles.bodyAr.copyWith(fontSize: 15),
                          ),
                          const SizedBox(height: 20),
                          AppButton.secondary(
                            label: l.cartContinueShopping,
                            onPressed: () => context.go('/rental'),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          for (final e in entries) CartItemTile(entry: e),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                l.cartTotal,
                                style: AppTextStyles.headlineAr.copyWith(
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                usd.format(controller.total),
                                textDirection: TextDirection.ltr,
                                style: AppTextStyles.headlineAr.copyWith(
                                  fontSize: 24,
                                  color: AppColors.gold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: AppButton.primary(
                              label: l.cartCheckoutWhatsapp,
                              onPressed: () {
                                final lines = entries
                                    .map((e) => '• ${e.name} × ${e.quantity}${e.priceUnit.isEmpty ? '' : ' × ${e.days} ${l.cartDays}'} = ${usd.format(e.lineTotal)}')
                                    .followedBy(['${l.cartTotal}: ${usd.format(controller.total)}'])
                                    .join('\n');
                                launchUrl(
                                  Uri.parse(
                                    'https://wa.me/${settings.whatsappNumber}?text=${Uri.encodeComponent(lines)}',
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}
