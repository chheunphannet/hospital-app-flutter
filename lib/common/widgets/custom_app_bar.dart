import 'package:hospital_app/common/constants/app_icons.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget{
  final String? title;
  final Widget? extraAction;
  final VoidCallback? onNotificationTap;

  const CustomAppBar({
    super.key,
    this.title,
    this.extraAction,
    this.onNotificationTap,
    });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  //kToolbarHeight is a built-in Flutter constant that represents the default height of an AppBar toolbar

  @override
  Widget build(BuildContext context) {
   return AppBar(
    title: Text(title ?? ''),
    leading: Image.asset(AppIcons.logo),
   );
  }
}