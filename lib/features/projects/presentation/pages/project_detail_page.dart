import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/fallback_image.dart';
import '../../application/projects_controller.dart';
import '../project_labels.dart';
import '../widgets/project_card.dart';

class ProjectDetailPage extends ConsumerWidget {
  final String id;
  const ProjectDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final all = ref.watch(projectsControllerProvider);
    final p = all.where((e) => e.id == id).firstOrNull;
    if (p == null) {
      return AppScaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(l.projNotFound, style: AppTextStyles.headlineAr.copyWith(fontSize: 22)),
            const SizedBox(height: 20),
            AppButton.secondary(label: l.projDetailBack, onPressed: () => context.go('/projects')),
          ]),
        ),
      );
    }
    final related = all.where((e) => e.id != p.id && e.category == p.category).followedBy(all.where((e) => e.id != p.id && e.category != p.category)).take(3).toList();
    final stats = [
      (Icons.place_outlined, l.projDetailLocation, p.location),
      (Icons.square_foot_rounded, l.projDetailArea, p.area > 0 ? '${p.area.round()} ${l.estAreaUnit}' : ''),
      (Icons.layers_outlined, l.projDetailFloors, p.floors > 0 ? '${p.floors}' : ''),
      (Icons.schedule_rounded, l.projDetailDuration, p.duration),
    ].where((s) => s.$3.isNotEmpty);
    final mobile = AppBreakpoints.isMobile(MediaQuery.sizeOf(context).width);

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          SizedBox(
            height: mobile ? 360 : 560,
            width: double.infinity,
            child: Stack(fit: StackFit.expand, children: [
              FallbackImage(url: p.imageUrl, fallbackAsset: p.fallbackImage),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, AppColors.navy], stops: [.4, 1]),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.bottomStart,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                  child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(mainAxisSize: MainAxisSize.min, children: [
                      AppBadge(l.categoryLabel(p.category), filled: true),
                      const SizedBox(width: 8),
                      AppBadge(l.statusLabel(p.status)),
                    ]),
                    const SizedBox(height: 14),
                    Text(p.title, style: AppTextStyles.headlineAr.copyWith(fontSize: mobile ? 32 : 48, height: 1.2)),
                  ]),
                ),
              ),
            ]),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 80),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: () => context.go('/projects'),
                      icon: const Icon(Icons.arrow_back_rounded, size: 18, color: AppColors.gold),
                      label: Text(l.projDetailBack, style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(spacing: 16, runSpacing: 16, children: [
                    for (final s in stats)
                      Container(
                        width: mobile ? double.infinity : 260,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: AppColors.navySurface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
                        child: Row(children: [
                          Icon(s.$1, color: AppColors.gold),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(s.$2, style: AppTextStyles.bodyAr.copyWith(fontSize: 12)),
                              const SizedBox(height: 2),
                              Text(s.$3, style: AppTextStyles.headlineAr.copyWith(fontSize: 19)),
                            ]),
                          ),
                        ]),
                      ),
                  ]),
                  const SizedBox(height: 36),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: Text(p.description, style: AppTextStyles.bodyAr.copyWith(fontSize: 16, height: 1.9, color: AppColors.greyLight)),
                  ),
                  const SizedBox(height: 40),
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.gold.withValues(alpha: .35)),
                      gradient: LinearGradient(colors: [AppColors.gold.withValues(alpha: .1), Colors.transparent]),
                    ),
                    child: Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 20, runSpacing: 16, children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                        Text(l.projCtaTitle, style: AppTextStyles.headlineAr.copyWith(fontSize: 24)),
                        const SizedBox(height: 6),
                        Text(l.projCtaSubtitle, style: AppTextStyles.bodyAr.copyWith(fontSize: 14)),
                      ]),
                      AppButton.primary(label: l.ctaButton, onPressed: () => context.go('/estimator')),
                    ]),
                  ),
                  if (related.isNotEmpty) ...[
                    const SizedBox(height: 56),
                    Text(l.projRelated, style: AppTextStyles.headlineAr.copyWith(fontSize: 26)),
                    const SizedBox(height: 20),
                    LayoutBuilder(builder: (_, c) {
                      final cols = AppBreakpoints.isMobile(c.maxWidth) ? 1 : 3;
                      final w = ((c.maxWidth - 24 * (cols - 1)) / cols).floorToDouble();
                      return Wrap(spacing: 24, runSpacing: 24, children: [for (final r in related) SizedBox(width: w, child: ProjectCard(project: r, height: 320))]);
                    }),
                  ],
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
