// features/home/presentation/widgets/services/service_bar.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/blur_switcher.dart';
import '../../../domain/service_item.dart';

/// شريط زجاجي: رقم وعنوان الخدمة + تبويبات البنود + وصف البند الفعّال + الأسهم.
/// `compact` للموبايل/التابلت: نفس المحتوى بس عمودي.
class ServiceBar extends StatelessWidget {
  final ServiceItem service;
  final int index;
  final int total;
  final int activeSub;
  final ValueChanged<int> onSubSelected;
  final Widget arrows;
  final bool compact;

  const ServiceBar({
    super.key,
    required this.service,
    required this.index,
    required this.total,
    required this.activeSub,
    required this.onSubSelected,
    required this.arrows,
    this.compact = false,
  });

  static String _pad(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final sub = service.subItems[activeSub];
    final hasTabs = service.subItems.length > 1;
    final title = Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
      Text('${_pad(index + 1)}/${_pad(total)}', style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontSize: 12, letterSpacing: 1.5)),
      const SizedBox(width: 12),
      Text(service.title, style: AppTextStyles.headlineAr.copyWith(fontSize: compact ? 24 : 28, height: 1.2)),
    ]);
    final tabs = Wrap(spacing: 8, runSpacing: 8, children: [
      for (var i = 0; i < service.subItems.length; i++)
        _SubTab(label: service.subItems[i].title, active: i == activeSub, onSelect: () => onSubSelected(i)),
    ]);
    final desc = BlurSwitcher(
      duration: const Duration(milliseconds: 400),
      maxBlur: 6,
      alignment: AlignmentDirectional.topStart,
      child: Text(sub.description,
          key: ValueKey(sub.title),
          maxLines: compact ? 3 : 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodyAr.copyWith(fontSize: 13.5, color: AppColors.greyLight)),
    );

    final content = compact
        ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            title, const SizedBox(height: 16), if (hasTabs) ...[tabs, const SizedBox(height: 12)], desc, const SizedBox(height: 16),
            Align(alignment: AlignmentDirectional.centerEnd, child: arrows),
          ])
        : Row(children: [
            title,
            Container(width: 1, height: 44, margin: const EdgeInsets.symmetric(horizontal: 24), color: AppColors.gold.withValues(alpha: .3)),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              if (hasTabs) ...[tabs, const SizedBox(height: 10)], desc,
            ])),
            const SizedBox(width: 24),
            arrows,
          ]);

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          decoration: BoxDecoration(
            color: AppColors.navy.withValues(alpha: .55),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.textPrimary.withValues(alpha: .08)),
          ),
          child: content,
        ),
      ),
    );
  }
}

class _SubTab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onSelect;
  const _SubTab({required this.label, required this.active, required this.onSelect});

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => onSelect(),
        child: GestureDetector(
          onTap: onSelect,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            decoration: BoxDecoration(
              color: active ? AppColors.gold : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: active ? AppColors.gold : AppColors.textPrimary.withValues(alpha: .25)),
            ),
            child: Text(label,
                style: AppTextStyles.bodyAr.copyWith(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: active ? AppColors.navy : AppColors.textPrimary,
                )),
          ),
        ),
      );
}
