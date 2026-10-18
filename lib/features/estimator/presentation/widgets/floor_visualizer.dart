// features/estimator/presentation/widgets/floor_visualizer.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class FloorVisualizer extends StatelessWidget {
  final int floors;
  const FloorVisualizer({super.key, required this.floors});

  static const double _floorHeight = 14; // ارتفاع طبيعي ثابت لكل طابق
  static const double _floorWidth = 70;
  static const double _gap = 2;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: FittedBox(
        fit: BoxFit.contain,          // يصغّر المبنى كامل ليدخل بالمساحة، بدون قص أو overflow
        alignment: Alignment.bottomCenter,
        child: Column(
          mainAxisSize: MainAxisSize.min,   // يبني بحجمه الطبيعي الكامل أولاً
          children: [
            for (int i = 0; i < floors; i++)
              Container(
                width: _floorWidth,
                height: _floorHeight,
                margin: EdgeInsets.only(bottom: i == floors - 1 ? 0 : _gap),
                decoration: BoxDecoration(
                  color: AppColors.navySurface,
                  border: Border.all(color: AppColors.gold, width: 1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}