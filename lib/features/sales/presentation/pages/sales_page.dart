import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/app_breakpoints.dart';

import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../catalog/catalog/application/products_controller.dart';
import '../../../catalog/catalog/domain/product.dart';
import '../../../catalog/catalog/presentation/widgets/product_card.dart';

class SalesPage extends ConsumerWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final items = ref.watch(productsControllerProvider).where((p) => p.type == ProductType.sale).toList();

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          PageHeader(title: l.salesPageTitle, subtitle: l.salesPageSubtitle),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 50),
            child: LayoutBuilder(builder: (_, c) {
              final cols = AppBreakpoints.isMobile(c.maxWidth) ? 1 : (AppBreakpoints.isTablet(c.maxWidth) ? 2 : 3);
              final width = (c.maxWidth - 20 * (cols - 1)) / cols;
              return Wrap(spacing: 20, runSpacing: 20, children: [for (final p in items) ProductCard(product: p, width: width)]);
            }),
          ),
          const AppFooter(),
        ]),
      ),
    );
  }
}