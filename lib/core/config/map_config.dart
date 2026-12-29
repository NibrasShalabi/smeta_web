// core/config/map_config.dart
import 'secrets.dart';

/// إعدادات الخريطة. القيم من secrets.dart (مخفي عن git).
/// بدون key بترجع الخريطة لـ OSM (للتطوير بس).
class MapConfig {
  MapConfig._();

  static bool get hasMapTiler => Secrets.mapTilerKey.isNotEmpty;

  static String get tileUrl => hasMapTiler
      ? 'https://api.maptiler.com/maps/${Secrets.mapTilerStyle}/{z}/{x}/{y}@2x.png?key=${Secrets.mapTilerKey}'
      : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  static String get attribution => hasMapTiler ? '© MapTiler © OpenStreetMap contributors' : '© OpenStreetMap contributors';
}
