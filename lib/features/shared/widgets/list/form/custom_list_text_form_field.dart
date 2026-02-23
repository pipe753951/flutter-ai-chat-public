import 'package:flutter/material.dart';

class CustomListTextFormField extends StatelessWidget {
  /// [InputDecoration] label.
  final String? label;

  /// [TextFormField] initial value.
  final String? initialValue;

  /// Hint text.
  final String? hintText;

  /// [InputDecoration] prefix icon, shown as [IconData].
  final IconData? prefixIcon;

  /// Is this text multiline? (default: false).
  final bool multiline;

  /// Input [BorderRadius] (by default is 16).
  final BorderRadius? borderRadius;

  const CustomListTextFormField({
    super.key,
    this.label,
    this.initialValue,
    this.hintText,

    this.prefixIcon,
    this.multiline = false,

    this.borderRadius,
  });

  CustomListTextFormField copyWith({
    String? label,
    String? initialValue,
    BorderRadius? borderRadius,
  }) => CustomListTextFormField(
    label: label ?? this.label,
    initialValue: initialValue ?? this.initialValue,
    borderRadius: borderRadius ?? this.borderRadius,
  );

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final InputBorder inputBorder = OutlineInputBorder(
      borderRadius: borderRadius ?? BorderRadius.circular(16),
    );

    return TextFormField(
      initialValue: initialValue,

      keyboardType: multiline ? TextInputType.multiline : null,
      minLines: multiline ? 1 : null,
      maxLines: multiline ? null : 1,

      decoration: InputDecoration(
        filled: true,
        fillColor: colorScheme.surfaceContainerHigh,
        hoverColor: colorScheme.surfaceContainerHighest,

        hintText: hintText,

        prefixIcon: (prefixIcon == null) ? null : Icon(prefixIcon),
        contentPadding: const EdgeInsets.all(16),

        border: inputBorder,
        enabledBorder: inputBorder.copyWith(borderSide: BorderSide.none),
        label: (label == null) ? null : Text(label!),
      ),
    );
  }
}
