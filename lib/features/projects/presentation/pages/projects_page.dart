import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/filter_pill.dart';
import '../../../../core/widgets/image_hero.dart';
import '../../application/projects_controller.dart';
import '../../domain/projects.dart';
import '../project_labels.dart';
import '../widgets/project_card.dart';

class ProjectsPage extends ConsumerStatefulWidget {
  const ProjectsPage({super.key});

  @override
  ConsumerState<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends ConsumerState<ProjectsPage> {
  ProjectStatus? _status;
  ProjectCategory? _category;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final all = ref.watch(projectsControllerProvider);
    final items = all.where((p) => (_status == null || p.status == _status) && (_category == null || p.category == _category)).toList();
    final completed = all.where((p) => p.status == ProjectStatus.completed).length;

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          ImageHero(
            image: AppImages.svcTower,
            title: l.projectsPageTitle,
            subtitle: l.projectsPageSubtitle,
            child: Wrap(spacing: 32, runSpacing: 12, children: [
              _HeroStat('$completed', l.projStatusCompleted),
              _HeroStat('${all.length - completed}', l.projStatusInProgress),
            ]),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1280),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 80),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  _FilterRow(children: [
                    FilterPill(l.filterAll, selected: _status == null, onTap: () => setState(() => _status = null)),
                    for (final s in ProjectStatus.values) FilterPill(l.statusLabel(s), selected: _status == s, onTap: () => setState(() => _status = s)),
                  ]),
                  const SizedBox(height: 12),
                  _FilterRow(children: [
                    FilterPill(l.filterAll, selected: _category == null, onTap: () => setState(() => _category = null), subtle: true),
                    for (final c in ProjectCategory.values) FilterPill(l.categoryLabel(c), selected: _category == c, onTap: () => setState(() => _category = c), subtle: true),
                  ]),
                  const SizedBox(height: 32),
                  if (items.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 60),
                      child: Text(l.projNoResults, textAlign: TextAlign.center, style: AppTextStyles.bodyAr.copyWith(fontSize: 15)),
                    )
                  else
                    LayoutBuilder(builder: (_, c) {
                      final cols = AppBreakpoints.isMobile(c.maxWidth) ? 1 : AppBreakpoints.isTablet(c.maxWidth) ? 2 : 3;
                      final w = ((c.maxWidth - 24 * (cols - 1)) / cols).floorToDouble();
                      return Wrap(spacing: 24, runSpacing: 24, children: [
                        for (final (i, p) in items.indexed)
                          i == 0 && cols > 1
                              ? SizedBox(width: c.maxWidth, child: ProjectCard(project: p, featured: true, height: 480))
                              : SizedBox(width: w, child: ProjectCard(project: p)),
                      ]);
                    }),
                ]),
              ),
            ),
          ),
          const AppFooter(),
        ]),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String value, label;
  const _HeroStat(this.value, this.label);

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
        Text(value, style: AppTextStyles.headlineAr.copyWith(fontSize: 34, color: AppColors.gold)),
        const SizedBox(width: 8),
        Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 14, color: AppColors.textPrimary)),
      ]);
}

class _FilterRow extends StatelessWidget {
  final List<Widget> children;
  const _FilterRow({required this.children});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: children));
}
