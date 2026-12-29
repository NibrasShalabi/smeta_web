import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../estimator/domain/estimator_types.dart';
import '../domain/estimator_pricing.dart';

part 'estimator_pricing_controller.g.dart';

@Riverpod(keepAlive: true)
class EstimatorPricingController extends _$EstimatorPricingController {
  @override
  EstimatorPricing build() => EstimatorPricing.defaults;

  void setRate(BuildingType type, FinishLevel level, double value) => state = state.withRate(type, level, value);
  void setExtra(EstimatorExtra extra, double value) => state = state.withExtra(extra, value);
}
