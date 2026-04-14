import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  final ColorScheme colorScheme;
  final String hintText;
  final double? width;
  final TextEditingController textController;
  final bool isTextHidden;
  final int minLines;
  final int maxLines;
  final FocusNode? focusNode;
  final void Function(String)? onChanged;
  const TextFieldWidget(
      {super.key,
      required this.colorScheme,
      required this.hintText,
      required this.textController,
      required this.isTextHidden,
      this.minLines = 1,
      this.maxLines = 1,
      this.onChanged,
      this.focusNode,
      this.width});

  @override
  Widget build(BuildContext context) {
    return TextField(
      focusNode: focusNode,
      cursorColor: colorScheme.onPrimaryContainer,
      style:
          TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 16),
      decoration: InputDecoration(
        filled: true,
        fillColor: colorScheme.primaryContainer,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        labelText: hintText,
        alignLabelWithHint: true,
        labelStyle: TextStyle(
            color: colorScheme.onPrimaryContainer,
            fontWeight: FontWeight.bold,
            fontSize: 16),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
                width: 1, color: colorScheme.onPrimaryContainer)),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none),
      ),
      obscureText: isTextHidden,
      controller: textController,
      minLines: minLines,
      maxLines: maxLines,
      onChanged: (value) {
        onChanged?.call(value);
      },
    );
  }
}
