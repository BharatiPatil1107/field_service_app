import 'package:get/get.dart';
import 'app_routes.dart';

// Authentication
import '../../features/authentication/bindings/auth_binding.dart';
import '../../features/authentication/views/splash_screen.dart';
import '../../features/authentication/views/onboarding_screen.dart';
import '../../features/authentication/views/login_screen.dart';

// Navigation Shell
import '../../features/navigation/bindings/navigation_binding.dart';
import '../../features/navigation/views/main_navigation_screen.dart';

// Feature Views & Bindings
import '../../features/dashboard/bindings/dashboard_binding.dart';
import '../../features/dashboard/views/dashboard_view.dart';
import '../../features/jobs/bindings/jobs_binding.dart';
import '../../features/jobs/views/jobs_view.dart';
import '../../features/job_details/bindings/job_details_binding.dart';
import '../../features/job_details/views/job_details_view.dart';
import '../../features/attendance/bindings/attendance_binding.dart';
import '../../features/attendance/views/attendance_view.dart';
import '../../features/timer/bindings/timer_binding.dart';
import '../../features/timer/views/timer_view.dart';
import '../../features/worksheets/bindings/worksheets_binding.dart';
import '../../features/worksheets/views/worksheets_view.dart';
import '../../features/materials/bindings/materials_binding.dart';
import '../../features/materials/views/materials_view.dart';
import '../../features/map/bindings/map_binding.dart';
import '../../features/map/views/map_view.dart';
import '../../features/routes/bindings/routes_binding.dart';
import '../../features/routes/views/routes_view.dart';
import '../../features/customers/bindings/customers_binding.dart';
import '../../features/customers/views/customers_view.dart';
import '../../features/customers/views/customer_details_view.dart';
import '../../features/visits/bindings/visits_binding.dart';
import '../../features/visits/views/visits_view.dart';
import '../../features/expenses/bindings/expenses_binding.dart';
import '../../features/expenses/views/expenses_view.dart';
import '../../features/team/bindings/team_binding.dart';
import '../../features/team/views/team_view.dart';
import '../../features/analytics/bindings/analytics_binding.dart';
import '../../features/analytics/views/analytics_view.dart';
import '../../features/notifications/bindings/notifications_binding.dart';
import '../../features/notifications/views/notifications_view.dart';
import '../../features/profile/bindings/profile_binding.dart';
import '../../features/profile/views/profile_view.dart';
import '../../features/settings/bindings/settings_binding.dart';
import '../../features/settings/views/settings_view.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const MainNavigationScreen(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.jobs,
      page: () => const JobsView(),
      binding: JobsBinding(),
    ),
    GetPage(
      name: AppRoutes.jobDetails,
      page: () => const JobDetailsView(),
      binding: JobDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.attendance,
      page: () => const AttendanceView(),
      binding: AttendanceBinding(),
    ),
    GetPage(
      name: AppRoutes.timer,
      page: () => const TimerView(),
      binding: TimerBinding(),
    ),
    GetPage(
      name: AppRoutes.worksheets,
      page: () => const WorksheetsView(),
      binding: WorksheetsBinding(),
    ),
    GetPage(
      name: AppRoutes.materials,
      page: () => const MaterialsView(),
      binding: MaterialsBinding(),
    ),
    GetPage(
      name: AppRoutes.map,
      page: () => const MapView(),
      binding: MapBinding(),
    ),
    GetPage(
      name: AppRoutes.routes,
      page: () => const RoutesView(),
      binding: RoutesBinding(),
    ),
    GetPage(
      name: AppRoutes.customers,
      page: () => const CustomersView(),
      binding: CustomersBinding(),
    ),
    GetPage(
      name: AppRoutes.customerDetails,
      page: () => const CustomerDetailsView(),
      binding: CustomersBinding(),
    ),
    GetPage(
      name: AppRoutes.visits,
      page: () => const VisitsView(),
      binding: VisitsBinding(),
    ),
    GetPage(
      name: AppRoutes.expenses,
      page: () => const ExpensesView(),
      binding: ExpensesBinding(),
    ),
    GetPage(
      name: AppRoutes.team,
      page: () => const TeamView(),
      binding: TeamBinding(),
    ),
    GetPage(
      name: AppRoutes.analytics,
      page: () => const AnalyticsView(),
      binding: AnalyticsBinding(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
  ];
}
