import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/projects.dart';

part 'projects_controller.g.dart';

@Riverpod(keepAlive: true)
class ProjectsController extends _$ProjectsController {
  // TODO: بيانات تجريبية — تُستبدل بمشاريع الشركة الحقيقية من لوحة الأدمن
  @override
  List<Project> build() => const [
        Project(id: 'pr1', title: 'برج النخيل', category: ProjectCategory.tower, description: 'برج سكني من 12 طابق بمرافق مشتركة كاملة وواجهات زجاجية.', location: 'دمشق', duration: '30 شهر', floors: 12, area: 9600),
        Project(id: 'pr2', title: 'فيلا الروضة', category: ProjectCategory.villa, description: 'فيلا خاصة بتصميم عصري ومساحات خارجية واسعة ومسبح.', location: 'يعفور', duration: '14 شهر', floors: 2, area: 650),
        Project(id: 'pr3', title: 'عمارة الياسمين', category: ProjectCategory.building, description: 'عمارة سكنية من 6 طوابق بواجهة حجرية.', location: 'المزة', duration: '18 شهر', floors: 6, area: 2400),
        Project(id: 'pr4', title: 'مجمع الشام التجاري', category: ProjectCategory.commercial, status: ProjectStatus.inProgress, description: 'مجمع محلات ومكاتب بمساحات مرنة ومواقف سيارات.', location: 'دمشق', duration: '24 شهر', floors: 4, area: 5200),
        Project(id: 'pr5', title: 'فيلا التلال', category: ProjectCategory.villa, status: ProjectStatus.inProgress, description: 'فيلا فاخرة بإطلالة جبلية وإكساء حجري كامل.', location: 'الديماس', duration: '12 شهر', floors: 3, area: 720),
      ];

  void add(Project p) => state = [...state, p];
  void update(Project p) => state = [for (final x in state) if (x.id == p.id) p else x];
  void remove(String id) => state = state.where((p) => p.id != id).toList();
}
