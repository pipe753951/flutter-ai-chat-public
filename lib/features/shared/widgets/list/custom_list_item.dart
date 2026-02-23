import 'package:flutter/material.dart';

class CustomListItem extends StatelessWidget {
  /// Menu item label.
  final String label;

  /// [IconData] of menu item.
  final IconData icon;

  /// A custom trailing.
  final Widget? trailing;

  /// On tap callback.
  final VoidCallback? onTap;

  /// Item background color.
  final Color? backgroundColor;

  /// Items color.
  final Color? itemsColor;

  /// Is the first item?
  final bool first;

  /// Is the last item?
  final bool last;

  /// External radius for item.
  static Radius externalRadius = Radius.circular(15);

  /// Internal radius for item.
  static Radius internalRadius = Radius.circular(5);

  const CustomListItem({
    super.key,

    required this.label,
    required this.icon,
    this.trailing,

    this.onTap,

    this.backgroundColor,
    this.itemsColor,

    this.first = false,
    this.last = false,
  });

  /// Copy Widget with custom data.
  CustomListItem copyWith({
    String? label,
    IconData? icon,
    Widget? trailing,
    VoidCallback? onTap,
    Color? backgroundColor,
    Color? itemsColor,
    bool? first,
    bool? last,
  }) => CustomListItem(
    label: label ?? this.label,
    icon: icon ?? this.icon,
    trailing: trailing ?? this.trailing,
    onTap: onTap ?? this.onTap,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    itemsColor: itemsColor ?? this.itemsColor,
    first: first ?? this.first,
    last: last ?? this.last,
  );

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final TextStyle menuItemStyle = TextStyle(
      color: itemsColor ?? colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w500,
    );

    final BorderRadius listTileBorderRadius = BorderRadius.only(
      topLeft: first ? externalRadius : internalRadius,
      topRight: first ? externalRadius : internalRadius,
      bottomLeft: last ? externalRadius : internalRadius,
      bottomRight: last ? externalRadius : internalRadius,
    );

    return Container(
      constraints: BoxConstraints(minHeight: 56),
      width: double.infinity,
      child: Material(
        type: MaterialType.button,

        color: backgroundColor ?? colorScheme.surfaceContainerHigh,

        borderRadius: listTileBorderRadius,
        child: InkWell(
          borderRadius: listTileBorderRadius,

          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              children: [
                // Icon
                Icon(
                  icon,
                  color: itemsColor ?? colorScheme.onSurfaceVariant,
                  size: 24,
                ),
                SizedBox(width: 12),
                Expanded(child: Text(label, style: menuItemStyle)),

                if (trailing != null)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [SizedBox(width: 24), trailing!],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
