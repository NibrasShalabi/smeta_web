import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../../core/theme/app_colors.dart';

class MapSection extends StatelessWidget {
  const MapSection({super.key});

  // TODO: بدّل بإحداثيات موقع الشركة الفعلي
  static const _location = LatLng(33.5138, 36.2765);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      width: double.infinity,
      child: Stack(children: [
        FlutterMap(
          options: const MapOptions(initialCenter: _location, initialZoom: 15),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.smeta.app',
            ),
            MarkerLayer(markers: [
              Marker(
                point: _location,
                child: const Icon(Icons.location_on, color: AppColors.gold, size: 40),
              ),
            ]),
          ],
        ),
        // تعتيم خفيف ليتماشى مع ثيم الموقع الغامق
        IgnorePointer(
          child: Container(color: AppColors.navy.withValues(alpha: .35)),
        ),
        // إسناد OpenStreetMap - مطلوب حسب شروط الاستخدام
        Positioned(
          bottom: 4, left: 4,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            color: AppColors.navy.withValues(alpha: .6),
            child: const Text('© OpenStreetMap', style: TextStyle(color: Colors.white70, fontSize: 10)),
          ),
        ),
      ]),
    );
  }
}