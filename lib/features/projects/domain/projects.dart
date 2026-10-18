class Project {
  final String id;
  final String title, tag, description, location, duration;
  final int floors;
  final double area;
  final bool isCompleted;

  const Project({
    required this.id, required this.title, required this.tag, required this.description,
    this.location = '', this.duration = '', this.floors = 0, this.area = 0, this.isCompleted = true,
  });
}