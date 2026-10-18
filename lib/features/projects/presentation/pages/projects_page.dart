import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/projects_grid_section.dart';
import '../../application/projects_controller.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/whatsapp_floating_button.dart';
import '../../../../core/widgets/reveal_on_scroll.dart';
import '../../../../core/localization/l10n_extension.dart';

class ProjectsPage extends ConsumerWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final all = ref.watch(projectsControllerProvider);
    final completed = all.where((p) => p.isCompleted).toList();
    final potential = all.where((p) => !p.isCompleted).toList();

    return AppScaffold(
      body: Stack(children: [
        SingleChildScrollView(
          child: Column(children: [
            PageHeader(title: l.projectsPageTitle, subtitle: l.projectsPageSubtitle),
            RevealOnScroll(index: 1, child: ProjectsGridSection(title: l.completedProjectsTitle, subtitle: l.completedProjectsSubtitle, projects: completed)),
            RevealOnScroll(index: 2, child: ProjectsGridSection(title: l.potentialProjectsTitle, subtitle: l.potentialProjectsSubtitle, projects: potential)),
            const AppFooter(),
          ]),
        ),
        const WhatsAppFloatingButton(),
      ]),
    );
  }
}