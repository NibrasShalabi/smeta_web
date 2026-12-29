import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../admin/estimator_pricing/application/estimator_pricing_controller.dart';
import '../domain/estimate.dart';
import '../domain/estimator_types.dart';

part 'estimator_controller.g.dart';

@riverpod
class EstimatorController extends _$EstimatorController {
  static const minArea = 80.0, maxArea = 2000.0;

  @override
  EstimateInput build() => const EstimateInput();

  void setType(BuildingType t) => state = state.copyWith(type: t, floors: state.floors);
  void setFloors(int f) => state = state.copyWith(floors: f);
  void setArea(double a) => state = state.copyWith(area: a.clamp(minArea, maxArea));
  void setFinish(FinishLevel f) => state = state.copyWith(finish: f);
  void toggleExtra(EstimatorExtra e) =>
      state = state.copyWith(extras: state.extras.contains(e) ? ({...state.extras}..remove(e)) : {...state.extras, e});
}

@riverpod
Estimate estimate(Ref ref) => Estimate.of(ref.watch(estimatorControllerProvider), ref.watch(estimatorPricingControllerProvider));
