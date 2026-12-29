import 'package:go_router/go_router.dart';
import '../../features/about/presentation/pages/about_page.dart';
import '../../features/admin/auth/presentation/pages/admin_login_page.dart';
import '../../features/admin/dashboard/presentation/pages/admin_dashboard_page.dart';
import '../../features/admin/estimator_pricing/presentation/pages/admin_estimator_pricing_page.dart';
import '../../features/admin/projects_management/presentation/pages/admin_projects_page.dart';
import '../../features/admin/settings/presentation/pages/admin_settings_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/catalog/catalog/presentation/pages/admin_catalog_page.dart';
import '../../features/catalog/catalog/presentation/pages/product_detail_page.dart';
import '../../features/estimator/presentation/pages/estimator_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/projects/presentation/pages/project_detail_page.dart';
import '../../features/projects/presentation/pages/projects_page.dart';
import '../../features/rental/presentation/pages/rental_page.dart';
import '../../features/sales/presentation/pages/sales_page.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(path: '/about', builder: (context, state) => const AboutPage()),
      GoRoute(path: '/projects', builder: (context, state) => const ProjectsPage()),
      GoRoute(path: '/projects/:id', builder: (context, state) => ProjectDetailPage(id: state.pathParameters['id']!)),
      GoRoute(path: '/rental', builder: (context, state) => const RentalPage()),
      GoRoute(path: '/rental/:id', builder: (context, state) => ProductDetailPage(id: state.pathParameters['id']!)),
      GoRoute(path: '/sales', builder: (context, state) => const SalesPage()),
      GoRoute(path: '/sales/:id', builder: (context, state) => ProductDetailPage(id: state.pathParameters['id']!)),
      GoRoute(path: '/estimator', builder: (context, state) => const EstimatorPage()),
      GoRoute(path: '/cart', builder: (context, state) => const CartPage()),
      GoRoute(path: '/admin/login', builder: (context, state) => const AdminLoginPage()),
      GoRoute(path: '/admin', builder: (context, state) => const AdminDashboardPage()),
      GoRoute(path: '/admin/catalog', builder: (context, state) => const AdminCatalogPage()),
      GoRoute(path: '/admin/projects', builder: (context, state) => const AdminProjectsPage()),
      GoRoute(path: '/admin/estimator-pricing', builder: (context, state) => const AdminEstimatorPricingPage()),
      GoRoute(path: '/admin/settings', builder: (context, state) => const AdminSettingsPage()),
      // GoRoute(path: '/contact', builder: (context, state) => const ContactPage()),
    ],
  );
}