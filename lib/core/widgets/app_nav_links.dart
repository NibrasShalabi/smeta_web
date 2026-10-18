import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../localization/l10n_extension.dart';
import '../scroll/home_section_scroll.dart';

class AppNavLinks extends ConsumerWidget {
  const AppNavLinks({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final items = <(String, VoidCallback)>[
      (l.navHome, () => context.go('/')),
      (l.navAbout, () {
        ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.about);
        context.go('/');
      }),
      (l.navProjects, () => context.go('/projects')),

      (l.navRental, () => context.go('/rental')),
      (l.navSales, () => context.go('/sales')),
      (l.navEstimator, () {
        ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.estimator);
        context.go('/');
      }),
      (l.navLocation, () {
        ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.location);
        context.go('/');
      }),
    ];
    return Row(
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _HoverLink(label: item.$1, onTap: item.$2),
          ),
        const SizedBox(width: 8),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.gold, foregroundColor: AppColors.navy, shape: const RoundedRectangleBorder()),
          onPressed: () {
            ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.contact);
            context.go('/');
          },
          child: Text(l.navContact),
        ),
      ],
    );
  }
}

class _HoverLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _HoverLink({required this.label, required this.onTap});

  @override
  State<_HoverLink> createState() => _HoverLinkState();
}

class _HoverLinkState extends State<_HoverLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: AppTextStyles.bodyAr.copyWith(
            fontSize: 14.5,
            color: _hovering ? AppColors.gold : AppColors.textPrimary,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}