import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../../features/admin/auth/application/admin_auth_controller.dart';

class AdminScaffold extends ConsumerWidget {
  final String title;
  final Widget body;
  const AdminScaffold({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAuth = ref.watch(adminAuthControllerProvider);
    if (!isAuth) {
      WidgetsBinding.instance.addPostFrameCallback((_) => context.go('/admin/login'));
      return const SizedBox.shrink();
    }
    final items = <(String, String, IconData)>[
      ('لوحة التحكم', '/admin', Icons.dashboard_outlined),
      ('المنتجات والفلاتر', '/admin/catalog', Icons.inventory_2_outlined),
      ('المشاريع', '/admin/projects', Icons.apartment_outlined),
      ('تسعير الحاسبة', '/admin/estimator-pricing', Icons.calculate_outlined),
      ('الإعدادات', '/admin/settings', Icons.settings_outlined),
    ];
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: Row(children: [
        Container(
          width: 240,
          color: AppColors.navySurface,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const SizedBox(height: 24),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Text('لوحة smeta', style: AppTextStyles.headlineAr.copyWith(color: AppColors.gold, fontSize: 18))),
            const SizedBox(height: 30),
            for (final item in items)
              ListTile(
                leading: Icon(item.$3, color: AppColors.textSecondary, size: 20),
                title: Text(item.$1, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontSize: 14)),
                onTap: () => context.go(item.$2),
              ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.error, size: 20),
              title: Text('تسجيل خروج', style: AppTextStyles.bodyAr.copyWith(color: AppColors.error, fontSize: 14)),
              onTap: () {
                ref.read(adminAuthControllerProvider.notifier).logout();
                context.go('/admin/login');
              },
            ),
            const SizedBox(height: 16),
          ]),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: AppTextStyles.headlineAr.copyWith(fontSize: 26)),
              const SizedBox(height: 24),
              Expanded(child: body),
            ]),
          ),
        ),
      ]),
    );
  }
}