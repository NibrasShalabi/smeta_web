import 'package:flutter/material.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/projects.dart';
import 'project_card.dart';

class ProjectsGridSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Project> projects;
  const ProjectsGridSection({super.key, required this.title, required this.subtitle, required this.projects});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 70),
      child: Column(children: [
        SectionHeader(title: title, subtitle: subtitle),
        const SizedBox(height: 40),
        LayoutBuilder(builder: (_, c) {
          final cols = AppBreakpoints.isMobile(c.maxWidth) ? 1 : (AppBreakpoints.isTablet(c.maxWidth) ? 2 : 3);
          final gap = 20.0;
          final cardWidth = (c.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(
            spacing: gap, runSpacing: 36,
            children: [for (final p in projects) ProjectCard(project: p, width: cardWidth)],
          );
        }),
      ]),
    );
  }
}