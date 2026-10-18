import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../admin/estimator_pricing/application/estimator_pricing_controller.dart';
import '../domain/estimator_types.dart';

part 'estimator_controller.g.dart';

class EstimatorState {
  final BuildingType buildingType;
  final int floors;
  final double area;
  final FinishLevel finishLevel;
  final int step;

  const EstimatorState({
    this.buildingType = BuildingType.villa,
    this.floors = 1,
    this.area = 150,
    this.finishLevel = FinishLevel.standard,
    this.step = 0,
  });

  EstimatorState copyWith({BuildingType? buildingType, int? floors, double? area, FinishLevel? finishLevel, int? step}) =>
      EstimatorState(
        buildingType: buildingType ?? this.buildingType,
        floors: floors ?? this.floors,
        area: area ?? this.area,
        finishLevel: finishLevel ?? this.finishLevel,
        step: step ?? this.step,
      );
}

@riverpod
class EstimatorController extends _$EstimatorController {
  @override
  EstimatorState build() => const EstimatorState();

  // TODO: أرقام placeholder - تُستبدل بأسعار السوق الفعلية قبل النشر
  static const Map<BuildingType, Map<FinishLevel, double>> _pricePerSqm = {
    BuildingType.villa: {FinishLevel.economic: 800, FinishLevel.standard: 1100, FinishLevel.luxury: 1600},
    BuildingType.building: {FinishLevel.economic: 700, FinishLevel.standard: 950, FinishLevel.luxury: 1400},
    BuildingType.tower: {FinishLevel.economic: 750, FinishLevel.standard: 1000, FinishLevel.luxury: 1500},
  };

  void setType(BuildingType t) => state = state.copyWith(buildingType: t);
  void setFloors(int f) => state = state.copyWith(floors: f);
  void setArea(double a) => state = state.copyWith(area: a);
  void setFinish(FinishLevel f) => state = state.copyWith(finishLevel: f);
  void next() => state = state.copyWith(step: (state.step + 1).clamp(0, 4));
  void back() => state = state.copyWith(step: (state.step - 1).clamp(0, 4));

  // احذف static const Map _pricePerSqm بالكامل من الأعلى، واستبدل الـ getter بـ:
  (double, double) get priceRange {
    final table = ref.read(estimatorPricingControllerProvider);
    final base = state.area * state.floors * table[state.buildingType]![state.finishLevel]!;
    return (base * 0.85, base * 1.15);
  }
}