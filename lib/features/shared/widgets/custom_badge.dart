import 'package:flutter/material.dart';

class CustomBadge extends StatelessWidget {
  /// [Badge] label.
  final String label;
  final IconData? icon;

  const CustomBadge({super.key, required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final TextStyle badgeTextStyle = TextStyle(fontSize: 12);
    return Container(
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: BoxBorder.all(
          color: colorScheme.onSecondaryContainer,
          width: 2,
        ),
      ),
      child: Badge(
        label: Row(
          children: [if (icon != null) Icon(icon, size: 14), Text(label)],
        ),
        textStyle: badgeTextStyle,

        backgroundColor: colorScheme.surfaceContainer,
        textColor: colorScheme.onSurface,

        padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
      ),
    );
  }
}
