import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../../core/config/map_config.dart';
import '../../../../core/theme/app_colors.dart';

class MapSection extends StatelessWidget {
  const MapSection({super.key});


  static const _location = LatLng(33.614806, 36.305972);
  @override
  Widget build(BuildContext context) => Container(
        height: 500,
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.gold.withValues(alpha: .25)),
        ),
        child: Stack(children: [
          FlutterMap(
            options: const MapOptions(initialCenter: _location, initialZoom: 15),
            children: [
              TileLayer(urlTemplate: MapConfig.tileUrl, userAgentPackageName: 'com.smeta.app'),
              const MarkerLayer(markers: [Marker(point: _location, width: 80, height: 80, child: _GoldPin())]),
            ],
          ),
          // تعتيم لبلاطات OSM الفاتحة بس، ستايل MapTiler غامق أصلاً
          if (!MapConfig.hasMapTiler) IgnorePointer(child: ColoredBox(color: AppColors.navy.withValues(alpha: .35), child: const SizedBox.expand())),
          // الإسناد إجباري حسب شروط MapTiler و OpenStreetMap
          PositionedDirectional(
            bottom: 8,
            end: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: AppColors.navy.withValues(alpha: .7), borderRadius: BorderRadius.circular(6)),
              child: Text(MapConfig.attribution, textDirection: TextDirection.ltr, style: const TextStyle(color: Colors.white70, fontSize: 10)),
            ),
          ),
        ]),
      );
}

/// علامة ذهبية بتوهج نابض.
class _GoldPin extends StatefulWidget {
  const _GoldPin();

  @override
  State<_GoldPin> createState() => _GoldPinState();
}

class _GoldPinState extends State<_GoldPin> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(alignment: Alignment.center, children: [
        AnimatedBuilder(
          animation: _pulse,
          builder: (_, _) => Container(
            width: 24 + 50 * _pulse.value,
            height: 24 + 50 * _pulse.value,
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.gold.withValues(alpha: .35 * (1 - _pulse.value))),
          ),
        ),
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.gold,
            border: Border.all(color: AppColors.navy, width: 3),
            boxShadow: [BoxShadow(color: AppColors.gold.withValues(alpha: .6), blurRadius: 16)],
          ),
        ),
      ]);
}
