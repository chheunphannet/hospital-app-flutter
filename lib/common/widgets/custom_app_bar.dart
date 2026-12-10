import 'package:hospital_app/common/constants/app_icons.dart';
import 'package:hospital_app/common/theme/app_theme.dart';
import 'package:hospital_app/common/widgets/bell_button.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? extraAction;
  final VoidCallback? onNotificationTap;

  static const double _height = 68;

  const CustomAppBar({
    super.key,
    this.title,
    this.extraAction,
    this.onNotificationTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(_height + 1);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.tertiary,
      elevation: 0, //Removes the default shadow below the AppBar
      scrolledUnderElevation:
          0, //kep bar stays the exact AppColor.tertiary color while scrolling
      toolbarHeight: _height,
      //tells AppBar not to automatically insert a default leading button
      automaticallyImplyLeading: false,
      centerTitle: false,
      titleSpacing: 12,
      leadingWidth: 58,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Center(
          child: Image.asset(
            AppIcons.logo,
            width: 42,
            height: 42,
            fit: BoxFit.contain,
          ),
        ),
      ),
      title: title == null
          ? null
          : Text(title!, style: const TextStyle(color: Colors.white)),
      actions: [
        if (extraAction != null) ...[extraAction!, const SizedBox(width: 10)],
        BellButton(onPressed: onNotificationTap),
        const SizedBox(width: 16),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColor.primary.p40),
      ),
    );
  }
}
