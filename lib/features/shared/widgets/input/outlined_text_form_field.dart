import 'package:flutter/material.dart';

class OutlinedTextFormField extends StatelessWidget {
  /// Label.
  final String? label;

  /// Label.
  final String? initialValue;

  const OutlinedTextFormField({
    super.key,
    this.label,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        label: (label == null) ? null : Text(label!),
      ),
    );
  }
}
