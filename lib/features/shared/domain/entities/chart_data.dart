import 'package:flutter/animation.dart';

class ChartData {
  /// Label
  final String x;
  /// Count.
  final double y;

  /// Color (used on some charts).
  final Color? color;

  ChartData(this.x, this.y, {this.color});
}
