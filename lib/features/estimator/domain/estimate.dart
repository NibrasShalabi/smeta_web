// features/estimator/domain/estimate.dart
import '../../admin/estimator_pricing/domain/estimator_pricing.dart';
import 'estimator_types.dart';

/// مدخلات الحاسبة.
class EstimateInput {
  final BuildingType type;
  final int floors;
  final double area; // مساحة الطابق الواحد م²
  final FinishLevel finish;
  final Set<EstimatorExtra> extras;

  const EstimateInput({
    this.type = BuildingType.villa,
    this.floors = 2,
    this.area = 200,
    this.finish = FinishLevel.standard,
    this.extras = const {},
  });

  double get totalArea => area * floors;

  EstimateInput copyWith({BuildingType? type, int? floors, double? area, FinishLevel? finish, Set<EstimatorExtra>? extras}) {
    final t = type ?? this.type;
    return EstimateInput(
      type: t,
      floors: t.clampFloors(floors ?? this.floors),
      area: area ?? this.area,
      finish: finish ?? this.finish,
      extras: extras ?? this.extras,
    );
  }
}

/// نتيجة الحساب مع التفصيل.
class Estimate {
  static const margin = 0.15;

  final double totalArea, rate, baseCost;
  final Map<EstimatorExtra, double> extrasCost;

  const Estimate._(this.totalArea, this.rate, this.baseCost, this.extrasCost);

  factory Estimate.of(EstimateInput i, EstimatorPricing p) {
    final rate = p.rate(i.type, i.finish);
    double costOf(EstimatorExtra e) => p.extra(e) *
        switch (e.unit) {
          ExtraUnit.fixed => 1,
          ExtraUnit.perFootprint => i.area,
          ExtraUnit.perTotalArea => i.totalArea,
          ExtraUnit.perFloor => i.floors.toDouble(),
        };
    return Estimate._(i.totalArea, rate, i.totalArea * rate, {for (final e in i.extras) e: costOf(e)});
  }

  double get extrasTotal => extrasCost.values.fold(0, (a, b) => a + b);
  double get total => baseCost + extrasTotal;
  double get min => total * (1 - margin);
  double get max => total * (1 + margin);
}
