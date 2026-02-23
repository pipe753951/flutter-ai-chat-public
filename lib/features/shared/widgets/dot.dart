import 'package:flutter/material.dart';

class Dot extends StatelessWidget {
  const Dot({super.key, this.dimension = 8});

  final double dimension;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: dimension,
      height: dimension,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
