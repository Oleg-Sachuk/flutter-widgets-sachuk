import 'package:material_ui/material_ui.dart';

enum CustomButtonStyle {
  primary,
  secondary,
  danger,
  outline,
}

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonStyle style;
  final Widget? icon;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = CustomButtonStyle.primary,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final callback = isLoading ? null : onPressed;

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading)
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else
          ?icon,
        if (isLoading || icon != null) const SizedBox(width: 8),
        Text(text),
      ],
    );

    switch (style) {
      case CustomButtonStyle.primary:
        return FilledButton(onPressed: callback, child: content);
      case CustomButtonStyle.secondary:
        return FilledButton.tonal(onPressed: callback, child: content);
      case CustomButtonStyle.danger:
        return FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          onPressed: callback,
          child: content,
        );
      case CustomButtonStyle.outline:
        return OutlinedButton(onPressed: callback, child: content);
    }
  }
}
