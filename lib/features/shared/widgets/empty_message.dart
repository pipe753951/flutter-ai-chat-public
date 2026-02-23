import 'package:flutter/material.dart';
import 'package:yes_no_app/features/shared/widgets/text/text.dart';

class EmptyMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<Widget>? actions;

  const EmptyMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16,
        children: [
          ClipOval(
            child: Container(
              width: 128,
              height: 128,
              color: colorScheme.secondaryContainer,
              child: Icon(
                icon,
                size: 64,
                color: colorScheme.primary,
              ),
            ),
          ),
          HeadlineMediumText(text: title),
          Text(
            subtitle,
            textAlign: TextAlign.center,
          ),
          ...?actions
        ],
      ),
    );
  }
}
