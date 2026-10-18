import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../localization/l10n_extension.dart';
import '../scroll/home_section_scroll.dart';

class AppNavDrawer extends ConsumerWidget {
  const AppNavDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final items = <(String, VoidCallback)>[
      (l10n.navHome, () => context.go('/')),
      (l10n.navAbout, () {
        ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.about);
        context.go('/');
      }),
      (l10n.navProjects, () => context.go('/projects')),
      (l10n.navRental, () => context.go('/rental')),
      (l10n.navSales, () => context.go('/sales')),
      (l10n.navEstimator, () {
        ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.estimator);
        context.go('/');
      }),
    ];

    return Drawer(
      backgroundColor: AppColors.navySurface,
      width: 280,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(l10n.appName, style: AppTextStyles.headlineAr.copyWith(fontSize: 22, color: AppColors.gold)),
            ),
            const SizedBox(height: 32),
            for (final item in items)
              ListTile(
                title: Text(item.$1, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontSize: 16)),
                onTap: () {
                  Navigator.pop(context);
                  item.$2();
                },
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: AppColors.gold, minimumSize: const Size.fromHeight(50), shape: const RoundedRectangleBorder()),
                onPressed: () {
                  Navigator.pop(context);
                  ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.contact);
                  context.go('/');
                },
                child: Text(l10n.navContact),
              ),
            ),
          ],
        ),
      ),
    );
  }
}