import 'package:flutter_svg/flutter_svg.dart';
import 'package:hospital_app/common/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class CustomNavIcon extends StatelessWidget{
  const CustomNavIcon({
    super.key,
    required this.iconPath,
    required this.label,
    required this.selected,
  });

  final String iconPath;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColor.primary : AppColor.tertiary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          iconPath,
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
        const SizedBox(height: 4),
        IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: color,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ), 
              ),
              const SizedBox(height: 2),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 3,
                decoration: BoxDecoration(
                  color: selected ? color : Colors.transparent,
                  borderRadius: BorderRadius.circular(2),
                )
              ),
            ],
          ),
        )
        
      ],
    );
  }
}