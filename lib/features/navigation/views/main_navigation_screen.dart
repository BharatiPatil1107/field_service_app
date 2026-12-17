import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../dashboard/views/dashboard_view.dart';
import '../../jobs/views/jobs_view.dart';
import '../../map/views/map_view.dart';
import '../../customers/views/customers_view.dart';
import '../../more/views/more_menu_screen.dart';
import '../controllers/main_navigation_controller.dart';

class MainNavigationScreen extends GetView<MainNavigationController> {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = const [
      DashboardView(),
      JobsView(),
      MapView(),
      CustomersView(),
      MoreMenuScreen(),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        final shouldPop = controller.handleBackPress();
        if (shouldPop) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        body: Obx(
          () => IndexedStack(
            index: controller.currentIndex.value,
            children: pages,
          ),
        ),
        bottomNavigationBar: Obx(
          () => NavigationBar(
            selectedIndex: controller.currentIndex.value,
            onDestinationSelected: controller.changeTab,
            indicatorColor: Theme.of(context).brightness == Brightness.dark
                ? AppColors.primarySurfaceDark
                : AppColors.primarySurface,
            backgroundColor: Theme.of(context).cardTheme.color,
            elevation: 0,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home, color: AppColors.primary),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.work_outline),
                selectedIcon: Icon(Icons.work, color: AppColors.primary),
                label: 'Jobs',
              ),
              NavigationDestination(
                icon: Icon(Icons.map_outlined),
                selectedIcon: Icon(Icons.map, color: AppColors.primary),
                label: 'Map',
              ),
              NavigationDestination(
                icon: Icon(Icons.people_outline),
                selectedIcon: Icon(Icons.people, color: AppColors.primary),
                label: 'Customers',
              ),
              NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                selectedIcon: Icon(Icons.grid_view, color: AppColors.primary),
                label: 'More',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
