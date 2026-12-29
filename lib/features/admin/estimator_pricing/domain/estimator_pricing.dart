// features/admin/estimator_pricing/domain/estimator_pricing.dart
import '../../../estimator/domain/estimator_types.dart';

/// أسعار الحاسبة بالدولار: سعر المتر حسب النوع والإكساء + سعر كل إضافة حسب وحدتها.
class EstimatorPricing {
  final Map<BuildingType, Map<FinishLevel, double>> rates;
  final Map<EstimatorExtra, double> extras;

  const EstimatorPricing({required this.rates, required this.extras});

  double rate(BuildingType t, FinishLevel f) => rates[t]?[f] ?? 0;
  double extra(EstimatorExtra e) => extras[e] ?? 0;

  EstimatorPricing withRate(BuildingType t, FinishLevel f, double v) => EstimatorPricing(
        rates: {for (final e in rates.entries) e.key: {...e.value, if (e.key == t) f: v}},
        extras: extras,
      );

  EstimatorPricing withExtra(EstimatorExtra e, double v) => EstimatorPricing(rates: rates, extras: {...extras, e: v});

  // TODO: أرقام placeholder بالدولار — تُستبدل بأسعار السوق الفعلية من لوحة الأدمن قبل النشر
  static const defaults = EstimatorPricing(
    rates: {
      BuildingType.villa: {FinishLevel.economic: 300, FinishLevel.standard: 420, FinishLevel.luxury: 600},
      BuildingType.building: {FinishLevel.economic: 260, FinishLevel.standard: 360, FinishLevel.luxury: 520},
      BuildingType.tower: {FinishLevel.economic: 300, FinishLevel.standard: 420, FinishLevel.luxury: 620},
    },
    extras: {
      EstimatorExtra.basement: 220,
      EstimatorExtra.pool: 18000,
      EstimatorExtra.landscaping: 8000,
      EstimatorExtra.boundaryWall: 9000,
      EstimatorExtra.elevator: 6000,
      EstimatorExtra.centralAc: 35,
      EstimatorExtra.underfloorHeating: 30,
      EstimatorExtra.smartHome: 20,
      EstimatorExtra.solar: 7000,
      EstimatorExtra.security: 2500,
    },
  );
}
