import 'dart:async';

import 'package:flutter/material.dart';

import 'package:yes_no_app/features/shared/infrastructure/infrasctucture.dart';

import 'package:yes_no_app/features/chat/domain/domain.dart';

// Types
typedef OnPermissionDeniedCallback = void Function();
typedef OnSendVoiceMessage = void Function(VoiceMessage message);

// TODO: Prevent voice message recording while calls.
class ChatVoiceRecorderProvider extends ChangeNotifier {
  ChatVoiceRecorderProvider(this.onSendVoiceMessage);

  /// Required functions
  final OnSendVoiceMessage onSendVoiceMessage;

  /// isRecording boolean (editing outside of this class is forbidden)
  bool _isRecording = false;
  bool get isRecording => _isRecording;

  final AudioRecordingService audioRecordingService =
      RecordAudioRecordingService();
  final PermissionsService permissionsService =
      PermissionHandlerPermissionsService();

  @override
  void dispose() {
    audioRecordingService.dispose();
    super.dispose();
  }

  /// Record audio using audiorecorder.
  /// By default, package 'record' is used.
  Future<void> startRecording({
    required OnPermissionDeniedCallback callOnPermissionDenied,
  }) async {
    // Check permission
    HandledPermissionStatus microphonePermissionStatus =
        await permissionsService.checkMicrophonePermission();

    // Try to request permission if possible
    if (microphonePermissionStatus == HandledPermissionStatus.notDetermined ||
        microphonePermissionStatus == HandledPermissionStatus.denied) {
      microphonePermissionStatus = await permissionsService
          .requestMicrophonePermission();
      return;
    }

    // If permission is permanently denied, call callOnPermissionDenied().
    if (microphonePermissionStatus ==
        HandledPermissionStatus.permanentlyDenied) {
      callOnPermissionDenied();
      return;
    }

    _isRecording = true;
    notifyListeners();

    // Start recording
    audioRecordingService.startRecording();
  }

  /// Stop audio recording.
  Future<void> stopRecording({bool cancel = true}) async {
    if (!isRecording) return;

    // Indicate that recording was ended and stop timer.
    _isRecording = false;

    notifyListeners();

    // Stop recording.
    try {
      final path = await audioRecordingService.stopRecording();
      if (cancel || path == null) return;

      _returnRecordedMessage(path);
    } catch (exception) {
      throw UnknownAudioRecordingException(
        originalException: Exception(exception),
      );
    }
  }

  /// Send a new [VoiceMessage] to proccess as widget MessageField has indicated.
  void _returnRecordedMessage(String path) {
    // Create voice message
    final VoiceMessage recordedVoiceMessage = VoiceMessage(
      fromWho: FromWho.me,
      location: path,
      dateTime: DateTime.now(),
    );

    onSendVoiceMessage(recordedVoiceMessage);
  }
}
