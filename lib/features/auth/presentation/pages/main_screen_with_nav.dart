import 'package:go_router/go_router.dart';
import 'package:hospital_app/common/constants/app_icons.dart';
import 'package:hospital_app/common/theme/app_theme.dart';
import 'package:hospital_app/common/widgets/custom_nav_icon.dart';
import 'package:material_ui/material_ui.dart';

class MainScreenWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainScreenWithNavBar({super.key, required this.navigationShell});

  static const _navItems = [
    (iconPath: AppIcons.home, label: 'Home'),
    (iconPath: AppIcons.packages, label: 'Packages'),
    (iconPath: AppIcons.appointment, label: 'Appointment'),
    (iconPath: AppIcons.profile, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColor.neutral,
        selectedIndex: navigationShell.currentIndex,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        height: 72,
        indicatorColor: Colors.transparent,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: [
          for (final item in _navItems)
            NavigationDestination(
              icon: CustomNavIcon(
                iconPath: item.iconPath,
                label: item.label,
                selected: false,
              ),
              selectedIcon: CustomNavIcon(
                iconPath: item.iconPath,
                label: item.label,
                selected: true,
              ),
              label: item.label,
            ),
        ],
      ),
    );
  }
}
