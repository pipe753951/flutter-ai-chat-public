import 'package:flutter/material.dart';

import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

class MessageFieldButton extends StatelessWidget {
  /// Is the button destined for voice recording?
  final bool isVoiceButton;

  /// Is recording a [VoiceMessage]?
  final bool isRecordingVoiceMessage;

  /// Is processing a [Message]?.
  final bool isProcessingAMessage;

  /// onTap callback.
  final GestureTapCallback? onTap;

  /// onLongPress callback.
  final GestureLongPressCallback? onLongPress;

  /// onLongPressMoveUpdate callback.
  final GestureLongPressMoveUpdateCallback? onLongPressMoveUpdate;

  /// onLongPressUp callback.
  final GestureLongPressUpCallback? onLongPressUp;

  const MessageFieldButton({
    super.key,
    required this.isVoiceButton,
    required this.isRecordingVoiceMessage,
    required this.isProcessingAMessage,

    this.onTap,
    this.onLongPress,
    this.onLongPressMoveUpdate,
    this.onLongPressUp,
  }) : assert(
         isVoiceButton || !isVoiceButton && !isRecordingVoiceMessage,
         'Setting isRecordingVoiceMessage is not allowed when isVoiceButton is false.',
       );

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return SizedBox.square(
      dimension: 50,
      child: Center(
        child: SizedBox.square(
          dimension: 40,
          child: AnimatedScale(
            scale: isRecordingVoiceMessage ? 2.5 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: CustomIconButton(
              background: colorScheme.primaryContainer,
              icon: isProcessingAMessage
                  ? SizedBox.square(
                    dimension: 30,
                    child: CircularProgressIndicator(
                        year2023: false,
                        color: colorScheme.onPrimaryContainer,
                        strokeWidth: 3,
                      ),
                  )
                  : _MessageButtonIcon(isVoiceButton: isVoiceButton),
              onTap: onTap,
              onLongPress: onLongPress,
              onLongPressMoveUpdate: onLongPressMoveUpdate,
              onLongPressUp: onLongPressUp,
            ),
          ),
        ),
      ),
    );
  }
}

class _MessageButtonIcon extends StatelessWidget {
  final bool isVoiceButton;

  const _MessageButtonIcon({required this.isVoiceButton});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      child: isVoiceButton
          ? Icon(
              Icons.mic_rounded,
              key: ValueKey('mic_icon'),
              color: colorScheme.onPrimaryContainer,
            )
          : Icon(
              Icons.arrow_upward_rounded,
              key: ValueKey('send_icon'),
              color: colorScheme.onPrimaryContainer,
            ),
    );
  }
}
