import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/admin/admin_scaffold.dart';
import '../../../../catalog/catalog/application/products_controller.dart';
import '../../../../contact/application/contact_messages_controller.dart';
import '../../../../projects/application/projects_controller.dart';


class AdminDashboardPage extends ConsumerWidget {
  const AdminDashboardPage({super.key});

  Widget _statCard(String label, String value) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: AppTextStyles.headlineAr.copyWith(fontSize: 28, color: AppColors.gold)),
        const SizedBox(height: 6),
        Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 13, color: AppColors.textSecondary)),
      ]),
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsControllerProvider);
    final projects = ref.watch(projectsControllerProvider);
    final messages = ref.watch(contactMessagesControllerProvider);

    return AdminScaffold(
      title: 'لوحة التحكم',
      body: ListView(children: [
        Row(children: [
          _statCard('عدد المنتجات', '${products.length}'),
          const SizedBox(width: 16),
          _statCard('عدد المشاريع', '${projects.length}'),
          const SizedBox(width: 16),
          _statCard('رسائل تواصل معنا', '${messages.length}'),
        ]),
        const SizedBox(height: 40),
        Text('آخر الرسائل', style: AppTextStyles.headlineAr.copyWith(fontSize: 20)),
        const SizedBox(height: 16),
        if (messages.isEmpty)
          Text('ما في رسائل بعد', style: AppTextStyles.bodyAr.copyWith(color: AppColors.textSecondary))
        else
          for (final m in messages)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(m.name, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                  Text(m.phone, style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontSize: 13)),
                ]),
                const SizedBox(height: 6),
                if (m.service.isNotEmpty) Text(m.service, style: AppTextStyles.bodyAr.copyWith(fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 6),
                Text(m.message, style: AppTextStyles.bodyAr.copyWith(fontSize: 14)),
              ]),
            ),
      ]),
    );
  }
}