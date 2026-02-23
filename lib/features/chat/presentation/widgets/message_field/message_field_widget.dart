import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:yes_no_app/config/helpers/human_duration.dart';

import 'package:yes_no_app/features/chat/presentation/providers/providers.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/message_field/message_field.dart';

class MessageField extends StatelessWidget {
  final OnSendTextMessage onSendTextMessage;
  final OnSendVoiceMessage onSendVoiceMessage;

  const MessageField({
    super.key,
    required this.onSendTextMessage,
    required this.onSendVoiceMessage,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ChatTextInputProvider(onSendTextMessage),
        ),
        ChangeNotifierProvider(
          create: (_) => ChatVoiceRecorderProvider(onSendVoiceMessage),
        ),
      ],
      child: _MessageFieldLayout(),
    );
  }
}

class _MessageFieldLayout extends StatelessWidget {
  const _MessageFieldLayout();

  @override
  Widget build(BuildContext context) {
    // App color scheme
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Material(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      color: colorScheme.surfaceContainerHigh,

      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Consumer<ChatVoiceRecorderProvider>(
              builder: (context, provider, child) {
                if (provider.isRecording) return SizedBox();
                return Flexible(
                  fit: FlexFit.loose,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 20,
                    ),
                    child: TextMessageField(),
                  ),
                );
              },
            ),
            Flexible(
              fit: FlexFit.loose,
              child: SizedBox(
                height: 55,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _MessageFieldMenu(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageFieldMenu extends StatefulWidget {
  @override
  State<_MessageFieldMenu> createState() => _MessageFieldMenuState();
}

class _MessageFieldMenuState extends State<_MessageFieldMenu> {
  /// Is the button destined for voice recording?
  bool isVoiceButton = true;

  /// Is recording a [VoiceMessage]?
  bool isRecordingVoiceMessage = false;

  /// Is processing a [Message]?.
  bool isProcessingAMessage = false;

  /// Voice Recording button drag offset
  double _dragOffset = 0.0;

  /// Position where the recording cancels.
  double _cancelThreshold = 200;

  /// Timer
  Timer? _timer;

  /// Record duration (in seconds)
  int _recordDuration = 0;

  String get recordDurationFormatted {
    return HumanDuration.formatDuration(seconds: _recordDuration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final Size screenSize = MediaQuery.of(context).size;
    _cancelThreshold = screenSize.width * 0.60;
  }

  @override
  Widget build(BuildContext context) {
    final chatTextInputProvider = context.watch<ChatTextInputProvider>();
    final chatProvider = context.watch<ChatProvider>();

    isVoiceButton = chatTextInputProvider.isTextFieldEmpty;
    isProcessingAMessage = chatProvider.isProcessingAMessage;

    return Stack(
      children: [
        if (isRecordingVoiceMessage)
          SizedBox.expand(
            child: VoiceMessageRecordingStatus(
              recordDurationFormatted: recordDurationFormatted,
            ),
          ),
        AnimatedPositioned(
          duration: isRecordingVoiceMessage
              ? const Duration(milliseconds: 50)
              : const Duration(milliseconds: 300),
          right: _dragOffset,
          child: MessageFieldButton(
            isVoiceButton: isVoiceButton,
            isRecordingVoiceMessage: isRecordingVoiceMessage,
            isProcessingAMessage: isProcessingAMessage,

            onTap: onTap,
            onLongPress: onLongPress,
            onLongPressMoveUpdate: onLongPressMoveUpdate,
            onLongPressUp: () => stopVoiceMessageRecording(cancel: false),
          ),
        ),
      ],
    );
  }

  void startVoiceMessageRecording() async {
    // Vibrate phone
    HapticFeedback.heavyImpact();

    setState(() {
      isRecordingVoiceMessage = true;
    });

    final chatVoiceRecorderProvider = context.read<ChatVoiceRecorderProvider>();

    await chatVoiceRecorderProvider.startRecording(
      callOnPermissionDenied: () => openPermissionDeniedDialog(context),
    );

    _startTimer();
  }

  void stopVoiceMessageRecording({bool cancel = true}) {
    if (!isRecordingVoiceMessage) return;

    // Vibrate phone
    HapticFeedback.vibrate();

    setState(() {
      isRecordingVoiceMessage = false;
      _dragOffset = 0;
      _stopTimer();
    });

    final chatVoiceRecorderProvider = context.read<ChatVoiceRecorderProvider>();
    chatVoiceRecorderProvider.stopRecording(cancel: cancel);
  }

  void onTap() {
    final chatTextInputProvider = context.read<ChatTextInputProvider>();

    // TODO: Implement voice message recording on tap.
    if (chatTextInputProvider.isTextFieldEmpty) return;

    final String messageText = chatTextInputProvider.textController.value.text;

    chatTextInputProvider.submitField(messageText);
  }

  void onLongPress() async {
    if (!isVoiceButton) return;

    startVoiceMessageRecording();
  }

  void onLongPressMoveUpdate(
    LongPressMoveUpdateDetails longPressMoveUpdateDetails,
  ) {
    if (!isRecordingVoiceMessage) return;

    final double offset = -longPressMoveUpdateDetails.localPosition.dx;
    if (offset < 0) return;

    setState(() {
      _dragOffset = offset;
    });

    if (_dragOffset >= _cancelThreshold) {
      stopVoiceMessageRecording();
      // stopRecording(cancel: true);
      // notifyListeners();
    }
  }

  void onLongPressUp() async {
    if (!isRecordingVoiceMessage) return;
    stopVoiceMessageRecording(cancel: false);
  }

  /// Start audio recording timer
  void _startTimer() {
    _recordDuration = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      setState(() {
        _recordDuration++;
      });
    });
  }

  /// Stop audio recording timer
  void _stopTimer() {
    _timer?.cancel();
    setState(() {
      _recordDuration = 0;
    });
  }

  void openPermissionDeniedDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permiso denegado'),
        content: Text(
          'No podemos acceder al micrófono. Para grabar audio, permite el acceso al micrófono en ajustes.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              openAppSettings();
              Navigator.pop(context);
            },
            child: const Text('Ajustes'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }
}
