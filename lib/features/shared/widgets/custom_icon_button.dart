import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  /// Background [Color].
  final Color background;

  /// CustomIconButton icon.
  final Widget icon;

  /// [CustomIconButton] width and height.
  final double dimension;

  /// onTap callback.
  final GestureTapCallback? onTap;

  /// onLongPress callback.
  final GestureLongPressCallback? onLongPress;

  /// onLongPressMoveUpdate callback.
  final GestureLongPressMoveUpdateCallback? onLongPressMoveUpdate;

  /// onLongPressUp callback.
  final GestureLongPressUpCallback? onLongPressUp;

  const CustomIconButton({
    super.key,
    required this.background,

    required this.icon,

    this.dimension = 50,

    this.onLongPress,
    this.onLongPressMoveUpdate,
    this.onLongPressUp,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension,
      child: Material(
        borderRadius: BorderRadius.circular(dimension),
        color: background,
        child: GestureDetector(
          onLongPress: onLongPress,
          onLongPressMoveUpdate: onLongPressMoveUpdate,
          onLongPressUp: onLongPressUp,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(dimension),
            child: Center(child: icon),
          ),
        ),
      ),
    );
  }
}
