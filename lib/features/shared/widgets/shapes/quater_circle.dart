import 'dart:math';

import 'package:flutter/material.dart';

class QuaterCircle extends StatelessWidget {
  const QuaterCircle({super.key, required this.alignment, required this.color});

  final Alignment alignment;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 30,
      child: CustomPaint(
        painter: QuaterCirclePainter(alignment: alignment, color: color),
      ),
    );
  }
}

class QuaterCirclePainter extends CustomPainter {
  QuaterCirclePainter({required this.alignment, required this.color});

  final Alignment alignment;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    late final double angleStart;
    late final Offset offset;

    switch (alignment) {
      case Alignment.topLeft:
        angleStart = pi;
        offset = Offset(size.height, size.width);
        break;

      case Alignment.topRight:
        angleStart = 3 * pi / 2;
        offset = Offset(0, size.width);
        break;

      case Alignment.bottomLeft:
        angleStart = pi / 2;
        offset = Offset(size.height, 0);
        break;

      case Alignment.bottomRight:
        angleStart = 0;
        offset = Offset(0, 0);
        break;

      default:
        throw UnimplementedError('Alignment $alignment isn\'t supported');
    }

    canvas.drawArc(
      Rect.fromCenter(
        center: offset,
        width: size.width * 2,
        height: size.height * 2,
      ),
      angleStart,
      pi / 2,
      true,
      paint,
    );
  }

  @override
  bool shouldRepaint(QuaterCirclePainter oldDelegate) => false;

  @override
  bool shouldRebuildSemantics(QuaterCirclePainter oldDelegate) => false;
}
