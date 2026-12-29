// features/home/presentation/widgets/projects_preview_section.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../projects/application/projects_controller.dart';
import '../../../projects/domain/projects.dart';
import '../../../projects/presentation/widgets/project_card.dart';

/// أحدث 3 مشاريع منفذة من بيانات المشاريع نفسها.
class ProjectsPreviewSection extends ConsumerWidget {
  const ProjectsPreviewSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final items = ref.watch(projectsControllerProvider).where((p) => p.status == ProjectStatus.completed).take(3).toList();
    if (items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(children: [
        SectionHeader(title: l.projectsTitle, subtitle: l.projectsSubtitle),
        const SizedBox(height: 44),
        LayoutBuilder(builder: (_, c) {
          if (AppBreakpoints.isMobile(c.maxWidth) || items.length < 3) {
            return Column(children: [for (final p in items) Padding(padding: const EdgeInsets.only(bottom: 16), child: ProjectCard(project: p, height: 320))]);
          }
          return SizedBox(
            height: 520,
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(flex: 13, child: ProjectCard(project: items[0], featured: true, height: 520)),
              const SizedBox(width: 16),
              Expanded(
                flex: 10,
                child: Column(children: [
                  ProjectCard(project: items[1], height: 252),
                  const SizedBox(height: 16),
                  ProjectCard(project: items[2], height: 252),
                ]),
              ),
            ]),
          );
        }),
        const SizedBox(height: 32),
        AppButton.secondary(label: l.projViewAll, onPressed: () => context.go('/projects')),
      ]),
    );
  }
}
