import 'package:flutter/material.dart';

/// A transparent [TextFormField] with customizable options.
class TransparentTextFormField extends StatelessWidget {
  /// FocusNode for focusing Text Form Field.
  final FocusNode? focusNode;

  /// Text editing controller.
  final TextEditingController? textEditingController;

  /// Callback on value changed.
  final ValueChanged? onFieldSubmitted;

  /// Hint text.
  final String? hintText;

  /// Is this text multiline? (default: false).
  final bool multiline;

  /// Is this text dense? (default: false).
  final bool? isDense;

  /// Field Padding.
  final EdgeInsetsGeometry padding;

  const TransparentTextFormField({
    super.key,
    this.onFieldSubmitted,
    this.focusNode,
    this.textEditingController,

    this.hintText,
    this.multiline = false,
    this.isDense = false,

    this.padding = const EdgeInsets.symmetric(horizontal: 15),
  });

  @override
  Widget build(BuildContext context) {
    final InputDecoration inputDecoration = InputDecoration(
      contentPadding: padding,
      hintText: hintText,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      isDense: isDense,
    );

    return TextFormField(
      focusNode: focusNode,
      controller: textEditingController,
      decoration: inputDecoration,
      onFieldSubmitted: onFieldSubmitted,
      keyboardType: multiline ? TextInputType.multiline : null,
      minLines: multiline ? 1 : null,
      maxLines: multiline ? null : 1,
    );
  }
}
