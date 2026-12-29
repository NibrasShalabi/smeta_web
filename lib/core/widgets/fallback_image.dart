// core/widgets/fallback_image.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// صورة من رابط (Cloudinary) إذا موجود، وإلا صورة محلية بديلة.
class FallbackImage extends StatelessWidget {
  final String? url;
  final String fallbackAsset;
  const FallbackImage({super.key, required this.url, required this.fallbackAsset});

  @override
  Widget build(BuildContext context) {
    Widget fallback() => Image.asset(fallbackAsset, fit: BoxFit.cover, errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.navySurface2));
    final u = url;
    return u == null || u.isEmpty ? fallback() : Image.network(u, fit: BoxFit.cover, errorBuilder: (_, _, _) => fallback());
  }
}
