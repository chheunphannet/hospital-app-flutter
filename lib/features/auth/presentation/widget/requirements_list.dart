import 'package:material_ui/material_ui.dart';
import 'package:hospital_app/common/theme/app_theme.dart';
import 'package:hospital_app/common/utils/validators.dart';

class RequirementsList extends StatelessWidget {
  const RequirementsList({super.key, required this.password});

  final String password;

  @override
  Widget build(BuildContext context) {
    final rules = [
      ('At least 8 characters', Validators.hasMinLength(password)),
      ('One lowercase letter (a-z)', Validators.hasLowercase(password)),
      ('One uppercase letter (A-Z)', Validators.hasUppercase(password)),
      ('One number (0-9)', Validators.hasNumber(password)),
      ('One symbol (!@#\$...)', Validators.hasSymbol(password)),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        for (final (label, isMet) in rules)
          _RequirementRow(label: label, isMet: isMet),
      ],
    );
  }
}

class _RequirementRow extends StatelessWidget {
  const _RequirementRow({required this.label, required this.isMet});

  final String label;
  final bool isMet;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedContainer(
          // when want to animated child
          duration: const Duration(microseconds: 200),
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isMet ? AppColor.tertiary : Colors.transparent,
            border: Border.all(
              color: isMet ? AppColor.tertiary : AppColor.accent,
              width: 1.4,
            ),
          ),
          child: isMet
              ? const Icon(Icons.check, size: 12, color: Colors.white)
              : null,
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: TextStyle(
            color: isMet ? AppColor.tertiary : AppColor.accent,
            fontSize: 13,
            fontWeight: isMet ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
