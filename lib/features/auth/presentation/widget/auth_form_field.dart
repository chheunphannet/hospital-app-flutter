
import 'package:material_ui/material_ui.dart';

import '../../../../common/theme/app_theme.dart';

class AuthFormField extends StatelessWidget {
  const AuthFormField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obsureText = false,
    this.suffixIcon,
    this.onChanged,
  });

  final String label;
  final String hintText; // Placeholder text inside the box
  final TextEditingController? controller; // Reads/sets the field's text value.
  final String? Function(String?)? validator;
  final TextInputType? keyboardType; // Keyboard action button
  final TextInputAction? textInputAction;
  final bool
  obsureText; // Hides characters with dots when true (used for Password)
  final Widget? suffixIcon; // Optional trailing icon inside the box the eye-off
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: AppColor.accent,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obsureText,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}
