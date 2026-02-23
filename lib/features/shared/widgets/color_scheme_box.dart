import 'package:flutter/material.dart';

import 'shapes/quater_circle.dart';

class ColorSchemeBox extends StatelessWidget {
  /// [ColorScheme] to reflect
  final ColorScheme colorScheme;
  
  /// Is this box selected?
  final bool selected;

  /// This box has a padding on right?
  final bool hasRightPadding;

  /// Callback on Select.
  final VoidCallback? onSelect;

  /// Box width and height.
  final double boxDimension;

  const ColorSchemeBox({
    super.key,

    required this.colorScheme,
    this.selected = false,
    this.hasRightPadding = false,

    this.onSelect,

    this.boxDimension = 80,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme currentColorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(right: hasRightPadding ? 10 : 0),
      child: SizedBox.square(
        dimension: boxDimension,
        child: Material(
          type: MaterialType.button,
          color: currentColorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onSelect,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _ColorSchemePreview(colorScheme: colorScheme),
                ),
                if (selected)
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Badge(
                      backgroundColor: currentColorScheme.primary,
                      label: Icon(
                        Icons.check,
                        size: 20,
                        color: currentColorScheme.onPrimary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ColorSchemePreview extends StatelessWidget {
  const _ColorSchemePreview({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return GridView(
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      children: [
        QuaterCircle(
          alignment: Alignment.topLeft,
          color: colorScheme.primaryContainer,
        ),
        QuaterCircle(
          alignment: Alignment.topRight,
          color: colorScheme.secondaryContainer,
        ),
        QuaterCircle(
          alignment: Alignment.bottomLeft,
          color: colorScheme.surfaceContainer,
        ),
        QuaterCircle(
          alignment: Alignment.bottomRight,
          color: colorScheme.primary,
        ),
      ],
    );
  }
}
