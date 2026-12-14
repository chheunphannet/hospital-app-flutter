import 'package:material_ui/material_ui.dart';
import 'package:hospital_app/common/theme/app_theme.dart';

enum AuthMode {
  email('email'),
  phone('phone');

  const AuthMode(this.label);
  final String label;
}

class AuthModeToggle extends StatelessWidget {
  const AuthModeToggle({
    super.key,
    required this.selectedMode,
    required this.onChanged,
  });

  final AuthMode selectedMode;
  final ValueChanged<AuthMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColor.neutral,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.primary.p80, width: 1.2),
      ),
      child: Row(
        children: [
          for (final mode in AuthMode.values)
            Expanded(
              child: _ToggleTab(
                label: mode.label,
                isSelected: selectedMode == mode,
                onTap: () => onChanged(mode),
              ),
            ),
        ],
      ),
    );
  }
}

class _ToggleTab extends StatelessWidget {
  const _ToggleTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // make
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque, // make the whole area tapable
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.tertiary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColor.tertiary,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
