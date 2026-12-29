import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/fallback_image.dart';
import '../../domain/projects.dart';
import '../project_labels.dart';

/// بطاقة مشروع: صورة كاملة بتدرج، شارات التصنيف والحالة، عنوان وأرقام. `featured` للبطاقة الكبيرة.
class ProjectCard extends StatefulWidget {
  final Project project;
  final bool featured;
  final double height;
  const ProjectCard({super.key, required this.project, this.featured = false, this.height = 380});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = widget.project;
    final stats = [
      if (p.floors > 0) '${p.floors} ${l.estFloorsUnit}',
      if (p.area > 0) '${p.area.round()} ${l.estAreaUnit}',
      if (p.location.isNotEmpty) p.location,
    ].join('  ·  ');

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: () => context.go('/projects/${p.id}'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: widget.height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _hover ? AppColors.gold.withValues(alpha: .6) : AppColors.border),
          ),
          child: Stack(fit: StackFit.expand, children: [
            AnimatedScale(scale: _hover ? 1.06 : 1, duration: const Duration(milliseconds: 600), curve: Curves.easeOut, child: FallbackImage(url: p.imageUrl, fallbackAsset: p.fallbackImage)),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, AppColors.navy], stops: [.35, 1]),
              ),
            ),
            PositionedDirectional(
              top: 16,
              start: 16,
              child: Row(children: [
                AppBadge(l.categoryLabel(p.category), filled: true),
                const SizedBox(width: 8),
                AppBadge(l.statusLabel(p.status)),
              ]),
            ),
            PositionedDirectional(
              start: 22,
              end: 22,
              bottom: 22,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.title, style: AppTextStyles.headlineAr.copyWith(fontSize: widget.featured ? 34 : 24, height: 1.2)),
                if (widget.featured && p.description.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(p.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTextStyles.bodyAr.copyWith(fontSize: 14, color: AppColors.greyLight)),
                ],
                if (stats.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(stats, style: AppTextStyles.bodyAr.copyWith(fontSize: 12.5, color: AppColors.gold)),
                ],
                AnimatedOpacity(
                  opacity: _hover ? 1 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Row(children: [
                      Text(l.projViewDetails, style: AppTextStyles.bodyAr.copyWith(fontSize: 13, color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.gold),
                    ]),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
