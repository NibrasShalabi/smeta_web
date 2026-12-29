// features/estimator/presentation/widgets/animated_amount.dart
import 'package:flutter/material.dart';
import '../estimator_labels.dart';

/// مبلغ بالدولار بيعدّ للقيمة الجديدة كل ما تتغير.
class AnimatedAmount extends StatelessWidget {
  final double value;
  final TextStyle style;
  const AnimatedAmount({super.key, required this.value, required this.style});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(end: value),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        builder: (_, v, _) => Text(usd.format(v), textDirection: TextDirection.ltr, style: style),
      );
}
