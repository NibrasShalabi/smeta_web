// features/home/presentation/widgets/services/service_card.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../domain/service_item.dart';

String _pad(int n) => n.toString().padLeft(2, '0');

/// بطاقة زجاجية: رقم الخدمة + عنوانها + بنودها الفرعية. `expand` لما تكون بارتفاع ثابت (ديسكتوب).
class ServiceCard extends StatelessWidget {
  final ServiceItem service;
  final int index;
  final int activeSub;
  final ValueChanged<int> onSubSelected;
  final bool expand;

  const ServiceCard({
    super.key,
    required this.service,
    required this.index,
    required this.activeSub,
    required this.onSubSelected,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            padding: const EdgeInsets.fromLTRB(32, 28, 32, 28),
            decoration: BoxDecoration(
              color: AppColors.navySurface.withValues(alpha: .55),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.textPrimary.withValues(alpha: .08)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              children: [
                _Header(title: service.title, number: index + 1),
                const SizedBox(height: 28),
                for (var i = 0; i < service.subItems.length; i++)
                  _SubItemTile(
                    item: service.subItems[i],
                    number: i + 1,
                    active: i == activeSub,
                    onSelect: () => onSubSelected(i),
                  ),
                if (expand) const Spacer(),
              ],
            ),
          ),
        ),
      );
}

class _Header extends StatelessWidget {
  final String title;
  final int number;
  const _Header({required this.title, required this.number});

  @override
  Widget build(BuildContext context) => Stack(clipBehavior: Clip.none, children: [
        PositionedDirectional(
          end: 0,
          top: -18,
          child: Text(_pad(number),
              style: AppTextStyles.headlineAr.copyWith(fontSize: 96, height: 1, color: AppColors.gold.withValues(alpha: .08))),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppTextStyles.headlineAr.copyWith(fontSize: 32, height: 1.2)),
          const SizedBox(height: 12),
          Container(width: 44, height: 2, color: AppColors.gold),
        ]),
      ]);
}

class _SubItemTile extends StatelessWidget {
  final ServiceSubItem item;
  final int number;
  final bool active;
  final VoidCallback onSelect;
  const _SubItemTile({required this.item, required this.number, required this.active, required this.onSelect});

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => onSelect(),
        child: GestureDetector(
          onTap: onSelect,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: active ? AppColors.gold.withValues(alpha: .10) : AppColors.navy.withValues(alpha: .25),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: active ? AppColors.gold.withValues(alpha: .55) : Colors.transparent),
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(_pad(number),
                  style: AppTextStyles.bodyAr.copyWith(fontSize: 12, color: active ? AppColors.gold : AppColors.grey, letterSpacing: 1)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(item.title,
                      style: AppTextStyles.bodyAr.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: active ? AppColors.goldLight : AppColors.textPrimary,
                      )),
                  const SizedBox(height: 4),
                  Text(item.description, style: AppTextStyles.bodyAr.copyWith(fontSize: 13, height: 1.6)),
                ]),
              ),
            ]),
          ),
        ),
      );
}
