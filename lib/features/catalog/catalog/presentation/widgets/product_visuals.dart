// features/catalog/catalog/presentation/widgets/product_visuals.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/application/company_settings_controller.dart';
import '../../../../../core/constants/app_images.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/fallback_image.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../domain/product.dart';

extension ProductLabels on AppLocalizations {
  String typeBadge(ProductType t) => t == ProductType.rental ? catalogRentBadge : catalogSaleBadge;
  String unit(ProductType t) => t == ProductType.rental ? perDay : '';
}

/// صورة المنتج: من Cloudinary إذا موجودة، وإلا صورة المعدات الافتراضية.
class ProductImage extends StatelessWidget {
  final Product product;
  const ProductImage({super.key, required this.product});

  @override
  Widget build(BuildContext context) => FallbackImage(url: product.imageUrl, fallbackAsset: AppImages.svcEquipment);
}

/// زر استفسار واتساب بالثيم الذهبي.
class InquiryButton extends ConsumerWidget {
  final String message;
  const InquiryButton({super.key, required this.message});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Tooltip(
        message: context.l10n.rentalWhatsappCta,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.gold,
            side: const BorderSide(color: AppColors.gold),
            padding: const EdgeInsets.all(14),
            minimumSize: Size.zero,
            shape: const RoundedRectangleBorder(),
          ),
          onPressed: () => launchUrl(
            Uri.parse('https://wa.me/${ref.read(companySettingsControllerProvider).whatsappNumber}?text=${Uri.encodeComponent(message)}'),
            mode: LaunchMode.externalApplication,
          ),
          child: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
        ),
      );
}
