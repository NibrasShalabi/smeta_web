import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/admin/admin_scaffold.dart';
import '../../../../../core/widgets/admin/admin_text_field.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../projects/application/projects_controller.dart';
import '../../../../projects/domain/projects.dart';
import '../../../../projects/presentation/project_labels.dart';
import '../../../../../core/localization/l10n_extension.dart';


class AdminProjectsPage extends ConsumerWidget {
  const AdminProjectsPage({super.key});

  void _openForm(BuildContext context, WidgetRef ref, {Project? existing}) {
    final title = TextEditingController(text: existing?.title);
    final desc = TextEditingController(text: existing?.description);
    final location = TextEditingController(text: existing?.location);
    final duration = TextEditingController(text: existing?.duration);
    final floors = TextEditingController(text: existing?.floors.toString());
    final area = TextEditingController(text: existing?.area.toString());
    var category = existing?.category ?? ProjectCategory.villa;
    var status = existing?.status ?? ProjectStatus.completed;
    final l = context.l10n;

    showDialog(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, setState) => AlertDialog(
      backgroundColor: AppColors.navySurface,
      title: Text(existing == null ? 'إضافة مشروع' : 'تعديل مشروع', style: AppTextStyles.headlineAr.copyWith(fontSize: 18)),
      content: SizedBox(width: 420, child: SingleChildScrollView(child: Column(children: [
        AdminTextField(label: 'عنوان المشروع', controller: title),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: DropdownButtonFormField<ProjectCategory>(
            initialValue: category, dropdownColor: AppColors.navySurface,
            decoration: const InputDecoration(labelText: 'التصنيف'),
            items: [for (final c in ProjectCategory.values) DropdownMenuItem(value: c, child: Text(l.categoryLabel(c)))],
            onChanged: (v) => setState(() => category = v!),
          )),
          const SizedBox(width: 12),
          Expanded(child: DropdownButtonFormField<ProjectStatus>(
            initialValue: status, dropdownColor: AppColors.navySurface,
            decoration: const InputDecoration(labelText: 'الحالة'),
            items: [for (final s in ProjectStatus.values) DropdownMenuItem(value: s, child: Text(l.statusLabel(s)))],
            onChanged: (v) => setState(() => status = v!),
          )),
        ]),
        const SizedBox(height: 12),
        AdminTextField(label: 'الوصف', controller: desc, maxLines: 3),
        const SizedBox(height: 12),
        AdminTextField(label: 'الموقع', controller: location),
        const SizedBox(height: 12),
        AdminTextField(label: 'مدة التنفيذ', controller: duration),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: AdminTextField(label: 'عدد الطوابق', controller: floors, keyboardType: TextInputType.number)),
          const SizedBox(width: 12),
          Expanded(child: AdminTextField(label: 'المساحة (م²)', controller: area, keyboardType: TextInputType.number)),
        ]),
      ]))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
        AppButton.primary(label: 'حفظ', onPressed: () {
          final project = Project(
            id: existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
            title: title.text.trim(), category: category, status: status, description: desc.text.trim(),
            location: location.text.trim(), duration: duration.text.trim(),
            floors: int.tryParse(floors.text) ?? 0, area: double.tryParse(area.text) ?? 0, imageUrl: existing?.imageUrl,
          );
          existing == null ? ref.read(projectsControllerProvider.notifier).add(project) : ref.read(projectsControllerProvider.notifier).update(project);
          Navigator.pop(ctx);
        }),
      ],
    )));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(projectsControllerProvider);
    return AdminScaffold(
      title: 'المشاريع',
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AppButton.primary(label: '+ إضافة مشروع', onPressed: () => _openForm(context, ref)),
        const SizedBox(height: 20),
        Expanded(child: ListView(children: [
          for (final p in projects)
            Container(
              margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.title, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                  Text('${context.l10n.categoryLabel(p.category)} · ${context.l10n.statusLabel(p.status)}', style: AppTextStyles.bodyAr.copyWith(fontSize: 12, color: AppColors.textSecondary)),
                ])),
                IconButton(icon: const Icon(Icons.edit, color: AppColors.gold, size: 20), onPressed: () => _openForm(context, ref, existing: p)),
                IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20), onPressed: () => ref.read(projectsControllerProvider.notifier).remove(p.id)),
              ]),
            ),
        ])),
      ]),
    );
  }
}