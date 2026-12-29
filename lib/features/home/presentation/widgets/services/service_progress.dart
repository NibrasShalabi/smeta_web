// features/home/presentation/widgets/services/service_progress.dart
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

/// شرطات تقدم: الفعّالة بتتعبّى مع وقت التبديل التلقائي، والكبس على أي وحدة بينقل إلها.
class ServiceProgress extends StatelessWidget {
  final int count;
  final int index;
  final Animation<double> progress;
  final ValueChanged<int> onSelect;

  const ServiceProgress({super.key, required this.count, required this.index, required this.progress, required this.onSelect});

  @override
  Widget build(BuildContext context) => Row(children: [
        for (var i = 0; i < count; i++)
          Expanded(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onSelect(i),
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 6, top: 10, bottom: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: SizedBox(
                      height: 3,
                      child: i == index
                          ? AnimatedBuilder(
                              animation: progress,
                              builder: (_, _) => LinearProgressIndicator(
                                value: progress.value,
                                backgroundColor: AppColors.border,
                                valueColor: const AlwaysStoppedAnimation(AppColors.gold),
                              ),
                            )
                          : ColoredBox(color: i < index ? AppColors.goldDark.withValues(alpha: .6) : AppColors.border),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ]);
}
