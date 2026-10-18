import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../application/cart_controller.dart';
import '../../domain/cart_entry.dart';

class CartItemTile extends ConsumerWidget {
  final CartEntry entry;
  const CartItemTile({super.key, required this.entry});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(cartControllerProvider.notifier);
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(entry.name, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('${entry.price.round()} ${entry.priceUnit}', style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontSize: 13)),
        ])),
        IconButton(icon: const Icon(Icons.remove, size: 18, color: AppColors.textPrimary), onPressed: () => controller.updateQuantity(entry.name, entry.quantity - 1)),
        Text('${entry.quantity}', style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary)),
        IconButton(icon: const Icon(Icons.add, size: 18, color: AppColors.textPrimary), onPressed: () => controller.updateQuantity(entry.name, entry.quantity + 1)),
        IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.error), onPressed: () => controller.remove(entry.name)),
      ]),
    );
  }
}