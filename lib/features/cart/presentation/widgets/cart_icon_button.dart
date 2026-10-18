import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../application/cart_controller.dart';

class CartIconButton extends ConsumerWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartControllerProvider).fold<int>(0, (s, e) => s + e.quantity);
    return Stack(clipBehavior: Clip.none, children: [
      IconButton(
        icon: const Icon(Icons.shopping_cart_outlined, color: AppColors.textPrimary),
        onPressed: () => context.go('/cart'),
      ),
      if (count > 0)
        Positioned(
          top: 6, right: 6,
          child: Container(
            constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(color: AppColors.gold, shape: BoxShape.circle),
            child: Text('$count', textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: AppColors.navy, fontWeight: FontWeight.bold)),
          ),
        ),
    ]);
  }
}