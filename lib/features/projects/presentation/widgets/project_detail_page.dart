import 'package:flutter/material.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/network_image_placeholder.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../domain/projects.dart';

class ProjectDetailPage extends StatelessWidget {
  final Project project;
  const ProjectDetailPage({super.key, required this.project});

  Widget _stat(String label, String value) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 12, color: AppColors.textSecondary)),
    const SizedBox(height: 4),
    Text(value, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
  ]);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          AspectRatio(aspectRatio: 16 / 7, child: NetworkImagePlaceholder(label: project.title)),
          Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(project.tag, style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontSize: 13)),
                const SizedBox(height: 8),
                Text(project.title, style: AppTextStyles.headlineAr.copyWith(fontSize: 30)),
                const SizedBox(height: 24),
                Wrap(spacing: 40, runSpacing: 16, children: [
                  _stat(l.projDetailLocation, project.location),
                  _stat(l.projDetailArea, '${project.area.round()} م²'),
                  _stat(l.projDetailFloors, '${project.floors}'),
                  _stat(l.projDetailDuration, project.duration),
                ]),
                const SizedBox(height: 28),
                Text(project.description, style: AppTextStyles.bodyAr.copyWith(fontSize: 15)),
                const SizedBox(height: 32),
                AppButton.secondary(label: l.projDetailBack, onPressed: () => Navigator.pop(context)),
              ]),
            ),
          ),
          const AppFooter(),
        ]),
      ),
    );
  }
}