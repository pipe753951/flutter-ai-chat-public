import 'package:flutter/material.dart';

class DisplayMediumText extends StatelessWidget {
  const DisplayMediumText({
    super.key,
    required this.text,
    this.padding = const EdgeInsets.all(5),
  });

  final String text;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: padding,
      child: Text(text, style: textTheme.displayMedium),
    );
  }
}
