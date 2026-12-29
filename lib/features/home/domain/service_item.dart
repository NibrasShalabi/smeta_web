// features/home/domain/service_item.dart
class ServiceSubItem {
  final String title;
  final String description;
  final String image;
  const ServiceSubItem({required this.title, required this.description, required this.image});
}

class ServiceItem {
  final String title;
  final List<ServiceSubItem> subItems;
  const ServiceItem({required this.title, required this.subItems});
}
