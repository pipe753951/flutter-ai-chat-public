import 'package:flutter/material.dart';

class CustomSideMenuItem extends StatelessWidget {
  /// Menu item label.
  final String label;

  /// [IconData] of menu item.
  final IconData icon;

  /// A text badge.
  final Widget? badgeText;

  /// On tap callback.
  final VoidCallback? onTap;

  /// Bool that indicates if item is selected.
  final bool selected;

  const CustomSideMenuItem({
    super.key,

    required this.label,
    required this.icon,
    this.badgeText,

    this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final TextStyle menuItemStyle = TextStyle(
      color: selected
          ? colorScheme.onSecondaryContainer
          : colorScheme.onSurfaceVariant,

      fontWeight: FontWeight.w500,
    );

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Material(
          type: MaterialType.button,

          color: selected ? colorScheme.secondaryContainer : Colors.transparent,

          borderRadius: BorderRadius.circular(56),
          child: InkWell(
            borderRadius: BorderRadius.circular(56),

            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 24),
              child: Row(
                children: [
                  // Icon
                  Icon(
                    icon,
                    color: selected
                        ? colorScheme.onSecondaryContainer
                        : colorScheme.onSurfaceVariant,
                    size: 24,
                  ),
                  SizedBox(width: 12),
                  Text(label, style: menuItemStyle),

                  if (badgeText != null)
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [SizedBox(width: 24), badgeText!],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
