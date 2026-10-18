import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../estimator/domain/estimator_types.dart';
import '../domain/estimator_pricing.dart';

part 'estimator_pricing_controller.g.dart';

typedef PricingTable = Map<BuildingType, Map<FinishLevel, double>>;

@riverpod
class EstimatorPricingController extends _$EstimatorPricingController {
  @override
  PricingTable build() => {
    BuildingType.villa: {FinishLevel.economic: 800, FinishLevel.standard: 1100, FinishLevel.luxury: 1600},
    BuildingType.building: {FinishLevel.economic: 700, FinishLevel.standard: 950, FinishLevel.luxury: 1400},
    BuildingType.tower: {FinishLevel.economic: 750, FinishLevel.standard: 1000, FinishLevel.luxury: 1500},
  };

  void setPrice(BuildingType type, FinishLevel level, double value) {
    final updated = {for (final e in state.entries) e.key: {...e.value}};
    updated[type]![level] = value;
    state = updated;
  }
}