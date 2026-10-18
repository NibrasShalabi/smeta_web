import 'package:flutter/material.dart';
import 'package:smeta_s/features/projects/presentation/widgets/project_detail_page.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/network_image_placeholder.dart';
import '../../domain/projects.dart';

class ProjectCard extends StatelessWidget {
  final Project project;
  final double width;
  const ProjectCard({super.key, required this.project, required this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProjectDetailPage(project: project))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AspectRatio(aspectRatio: 1.3, child: NetworkImagePlaceholder(label: project.title)),
          const SizedBox(height: 14),
          Text(project.tag, style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontSize: 12)),
          const SizedBox(height: 6),
          Text(project.title, style: AppTextStyles.headlineAr.copyWith(fontSize: 19)),
          const SizedBox(height: 6),
          Text(project.description, style: AppTextStyles.bodyAr.copyWith(fontSize: 13.5)),
        ]),
      ),
    );
  }
}