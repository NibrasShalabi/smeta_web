enum ProjectCategory { villa, building, tower, commercial }

enum ProjectStatus { completed, inProgress }

class Project {
  final String id;
  final String title, description, location, duration;
  final ProjectCategory category;
  final ProjectStatus status;
  final int floors;
  final double area;
  final String? imageUrl; // Cloudinary لاحقاً

  const Project({
    required this.id, required this.title, required this.description, required this.category,
    this.status = ProjectStatus.completed, this.location = '', this.duration = '', this.floors = 0, this.area = 0, this.imageUrl,
  });
}
