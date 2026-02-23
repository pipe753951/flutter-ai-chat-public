import 'package:flutter/material.dart';

import 'package:yes_no_app/features/chat/domain/domain.dart';

class TextBubbleMessage extends StatelessWidget {
  final TextMessage message;

  const TextBubbleMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final bool isMessageMine = message.fromWho == FromWho.me;

    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: 120, maxWidth: size.width * 0.75),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        child: Text(
          message.text,
          style: TextStyle(
            color: isMessageMine
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSecondaryContainer,
          ),
        ),
      ),
    );
  }
}
