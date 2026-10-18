import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/projects.dart';

part 'projects_controller.g.dart';

@riverpod
class ProjectsController extends _$ProjectsController {
  @override
  List<Project> build() => [
    const Project(id: 'pr1', title: 'برج النخيل', tag: 'برج سكني', description: 'برج سكني من 12 طابق بمرافق مشتركة كاملة.', isCompleted: true),
    const Project(id: 'pr2', title: 'فيلا الروضة', tag: 'فيلا', description: 'فيلا خاصة بتصميم عصري ومساحات خارجية واسعة.', isCompleted: true),
    const Project(id: 'pr3', title: 'عمارة الياسمين', tag: 'عمارة', description: 'عمارة سكنية من 6 طوابق بواجهة حجرية.', isCompleted: true),
    const Project(id: 'pr4', title: 'مجمع تجاري مقترح', tag: 'تجاري', description: 'نموذج لمجمع محلات بمساحات تأجير مرنة.', isCompleted: false),
    const Project(id: 'pr5', title: 'برج مكاتب مقترح', tag: 'برج', description: 'نموذج لبرج إداري بمعايير بيئية حديثة.', isCompleted: false),
  ];

  void add(Project p) => state = [...state, p];
  void update(Project p) => state = [for (final x in state) if (x.id == p.id) p else x];
  void remove(String id) => state = state.where((p) => p.id != id).toList();
}