import 'package:flutter/material.dart';

enum ButtonType {
  primary,
  secondary,
  tertiary,
}

class ButtonWidget extends StatelessWidget {
  final ColorScheme colorScheme;
  final double width;
  final double height;
  final Widget child;
  final Function() onPressed;
  final ButtonType buttonType;
  const ButtonWidget({
    super.key,
    required this.colorScheme,
    required this.onPressed,
    this.width = 300,
    this.height = 50,
    this.child = const SizedBox.shrink(),
    this.buttonType = ButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonType == ButtonType.primary ? colorScheme.primary : buttonType == ButtonType.secondary ? colorScheme.secondary : colorScheme.tertiary,
          foregroundColor: buttonType == ButtonType.primary ? colorScheme.onPrimary : buttonType == ButtonType.secondary ? colorScheme.onSecondary : colorScheme.onTertiary,
          fixedSize: Size(width, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onPressed,
        child: child);
  }
}
