import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

import 'package:yes_no_app/config/helpers/helpers.dart';
import 'package:yes_no_app/features/chat/domain/domain.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/messages/messages.dart';

class BubbleMessage extends StatelessWidget {
  const BubbleMessage({super.key, required this.message});

  // Message to be used. It's used to render the message depending on message type.
  final Message message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final Size size = MediaQuery.of(context).size;

    // Variable to determine fastly that if the message is mine of from other.
    final bool isThisMessageMine = message.fromWho == FromWho.me;

    // Used to display message in its correct position (left/right)
    return FadeIn(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
        child: Column(
          crossAxisAlignment: isThisMessageMine
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            // Message container
            Container(
              decoration: BoxDecoration(
                color: isThisMessageMine
                    ? colors.primaryContainer
                    : colors.secondaryContainer,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: isThisMessageMine
                      ? const Radius.circular(20)
                      : const Radius.circular(5),
                  bottomRight: isThisMessageMine
                      ? const Radius.circular(5)
                      : const Radius.circular(20),
                ),
              ),
              // Min and max sizes
              constraints: BoxConstraints(
                minWidth: 100,
                minHeight: 20,
                maxWidth: size.width * 0.75,
              ),

              // Message content (date-read status + message)
              child: Stack(
                children: [
                  Positioned(
                    bottom: 3,
                    right: 10,
                    child: MessageStatus(message: message),
                  ),
                  Builder(
                    builder: (context) {
                      if (message is TextMessage) {
                        // return Text('Prueba');
                        return TextBubbleMessage(
                          message: message as TextMessage,
                        );
                      } else if (message is ImageMessage) {
                        return ImageBubbleMessage(
                          imageMessage: message as ImageMessage,
                        );
                      } else if (message is VoiceMessage) {
                        return VoiceBubbleMessage(
                          key: ValueKey(message.dateTime.toString()),
                          voiceMessage: message as VoiceMessage,
                        );
                      }

                      // If message type isn't implemented, throw error.
                      throw UnimplementedError(
                        'Message type ${message.runtimeType} is not implemented.',
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MessageStatus extends StatelessWidget {
  const MessageStatus({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    final bool isMessageMine = message.fromWho == FromWho.me;

    final Color foregroundColor = isMessageMine
        ? colorScheme.onPrimaryContainer
        : colorScheme.onSecondaryContainer;

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Text(
          HumanDateTime.formatHourMinute(message.dateTime),
          style: textTheme.labelSmall?.copyWith(color: foregroundColor),
        ),
        if (isMessageMine)
          message.wasProcessed
              ? Icon(Icons.done_all_rounded, size: 18, color: foregroundColor)
              : SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(
                    year2023: false,
                    strokeWidth: 2,
                    color: foregroundColor,
                  ),
                ),
      ],
    );
  }
}
