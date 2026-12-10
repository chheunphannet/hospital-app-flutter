import 'package:flutter_svg/flutter_svg.dart';
import 'package:hospital_app/common/constants/app_icons.dart';
import 'package:hospital_app/common/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class BellButton extends StatelessWidget {
  const BellButton({super.key, this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.primary.p60,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: AppColor.primary, width: 1.2),
      ),
      // /Clips cleanly to the rounded corners with smooth edges.
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onPressed,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Center(
            child: SvgPicture.asset(
              AppIcons.bell,
              width: 22,
              height: 22,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
