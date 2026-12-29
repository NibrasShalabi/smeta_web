// features/estimator/domain/estimator_types.dart
enum BuildingType {
  villa(minFloors: 1, maxFloors: 4),
  building(minFloors: 2, maxFloors: 12),
  tower(minFloors: 10, maxFloors: 40);

  const BuildingType({required this.minFloors, required this.maxFloors});
  final int minFloors, maxFloors;

  int clampFloors(int f) => f.clamp(minFloors, maxFloors);
}

enum FinishLevel { economic, standard, luxury }

/// طريقة تسعير الإضافة.
enum ExtraUnit {
  fixed, // سعر مقطوع
  perFootprint, // لكل م² من مساحة الطابق الواحد
  perTotalArea, // لكل م² من المساحة الكلية
  perFloor, // لكل طابق
}

enum EstimatorExtra {
  basement(ExtraUnit.perFootprint),
  pool(ExtraUnit.fixed),
  landscaping(ExtraUnit.fixed),
  boundaryWall(ExtraUnit.fixed),
  elevator(ExtraUnit.perFloor),
  centralAc(ExtraUnit.perTotalArea),
  underfloorHeating(ExtraUnit.perTotalArea),
  smartHome(ExtraUnit.perTotalArea),
  solar(ExtraUnit.fixed),
  security(ExtraUnit.fixed);

  const EstimatorExtra(this.unit);
  final ExtraUnit unit;
}
