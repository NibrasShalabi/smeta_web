// features/estimator/presentation/estimator_labels.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_images.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/estimator_types.dart';

export '../../../core/utils/money.dart';

/// نصوص وصور وأيقونات أنواع الحاسبة بمكان واحد.
extension EstimatorLabels on AppLocalizations {
  String typeTitle(BuildingType t) => switch (t) {
        BuildingType.villa => estVilla,
        BuildingType.building => estBuilding,
        BuildingType.tower => estTower,
      };

  String typeDesc(BuildingType t) => switch (t) {
        BuildingType.villa => estVillaDesc,
        BuildingType.building => estBuildingDesc,
        BuildingType.tower => estTowerDesc,
      };

  String finishTitle(FinishLevel f) => switch (f) {
        FinishLevel.economic => estEconomic,
        FinishLevel.standard => estStandard,
        FinishLevel.luxury => estLuxury,
      };

  List<String> finishItems(FinishLevel f) => switch (f) {
        FinishLevel.economic => [estEco1, estEco2, estEco3, estEco4],
        FinishLevel.standard => [estStd1, estStd2, estStd3, estStd4],
        FinishLevel.luxury => [estLux1, estLux2, estLux3, estLux4],
      };

  String extraTitle(EstimatorExtra e) => switch (e) {
        EstimatorExtra.basement => estXBasement,
        EstimatorExtra.pool => estXPool,
        EstimatorExtra.landscaping => estXLandscaping,
        EstimatorExtra.boundaryWall => estXWall,
        EstimatorExtra.elevator => estXElevator,
        EstimatorExtra.centralAc => estXAc,
        EstimatorExtra.underfloorHeating => estXHeating,
        EstimatorExtra.smartHome => estXSmart,
        EstimatorExtra.solar => estXSolar,
        EstimatorExtra.security => estXSecurity,
      };

  String unitSuffix(ExtraUnit u) => switch (u) {
        ExtraUnit.fixed => '',
        ExtraUnit.perFootprint || ExtraUnit.perTotalArea => ' $estPerSqm',
        ExtraUnit.perFloor => ' $estPerFloor',
      };
}

extension BuildingTypeVisual on BuildingType {
  String get image => switch (this) {
        BuildingType.villa => AppImages.svcVilla,
        BuildingType.building => AppImages.svcBuilding,
        BuildingType.tower => AppImages.svcTower,
      };
}

extension EstimatorExtraVisual on EstimatorExtra {
  IconData get icon => switch (this) {
        EstimatorExtra.basement => Icons.foundation_rounded,
        EstimatorExtra.pool => Icons.pool_rounded,
        EstimatorExtra.landscaping => Icons.park_rounded,
        EstimatorExtra.boundaryWall => Icons.fence_rounded,
        EstimatorExtra.elevator => Icons.elevator_rounded,
        EstimatorExtra.centralAc => Icons.ac_unit_rounded,
        EstimatorExtra.underfloorHeating => Icons.heat_pump_rounded,
        EstimatorExtra.smartHome => Icons.home_max_rounded,
        EstimatorExtra.solar => Icons.solar_power_rounded,
        EstimatorExtra.security => Icons.videocam_rounded,
      };
}
