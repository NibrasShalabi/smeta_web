// features/projects/presentation/project_labels.dart
import '../../../core/constants/app_images.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/projects.dart';

extension ProjectLabels on AppLocalizations {
  String categoryLabel(ProjectCategory c) => switch (c) {
        ProjectCategory.villa => projCatVilla,
        ProjectCategory.building => projCatBuilding,
        ProjectCategory.tower => projCatTower,
        ProjectCategory.commercial => projCatCommercial,
      };

  String statusLabel(ProjectStatus s) => s == ProjectStatus.completed ? projStatusCompleted : projStatusInProgress;
}

extension ProjectVisual on Project {
  /// صورة Cloudinary إذا موجودة، وإلا صورة افتراضية حسب التصنيف.
  String get fallbackImage => switch (category) {
        ProjectCategory.villa => AppImages.svcVilla,
        ProjectCategory.building || ProjectCategory.commercial => AppImages.svcBuilding,
        ProjectCategory.tower => AppImages.svcTower,
      };
}
