import 'package:flutter/material.dart';
import 'package:hospital_app/common/theme/app_theme.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onPressed});
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.primary.p60,
      shape: CircleBorder(
        side: BorderSide(color: AppColor.primary, width: 1.2),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed ?? () => Navigator.of(context).maybePop(),
        child: const SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            Icons.u_turn_left_rounded,
            color: Colors.white70,
            size: 20,
          ),
        ),
      ),
    );
  }
}
