import 'package:material_ui/material_ui.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.foregroundColor,
    this.style,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    final ButtonStyle? effectiveStyle =
        (backgroundColor != null || foregroundColor != null || style != null)
        ? ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
          ).merge(style)
        : null;

    return ElevatedButton(
      style: effectiveStyle,
      onPressed: isLoading ? null : onPressed,
      child:
          isLoading // if true show loading if not show label text
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                // spinning circle
                strokeWidth: 2.2,
                color: foregroundColor ?? Colors.white,
              ),
            )
          : Text(label),
    );
  }
}
