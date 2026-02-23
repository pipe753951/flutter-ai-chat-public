import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:yes_no_app/features/chat/domain/domain.dart';

class AiModel {
  final String sessionId;
  final String userId;
  final String userName;
  final String reply;
  final DateTime timestamp;
  final String? audioMime;
  final String? audioBase64;
  final String? audioFilename;

  AiModel({
    required this.sessionId,
    required this.userId,
    required this.userName,
    required this.reply,
    required this.timestamp,
    this.audioMime,
    this.audioBase64,
    this.audioFilename,
  });

  factory AiModel.fromJson(Map<String, dynamic> json) => AiModel(
    sessionId: json["session_id"],
    userId: json["user_id"],
    userName: json["user_name"],
    reply: json["reply"],
    timestamp: (json["timestamp"] == null)
        ? DateTime.now()
        : DateTime.tryParse(json["timestamp"])!.toLocal(),
    audioMime: json["audio_mime"],
    audioBase64: json["audio_base64"],
    audioFilename: json["audio_filename"],
  );

  Future<Message> toMessageEntity() async {
    // If there isn't a audio, return message as text.
    if (audioMime == null) {
      return TextMessage(
        fromWho: FromWho.other,
        dateTime: timestamp,
        text: reply,
      );
    }

    // Else, process voice message and return message as audio.
    final File voiceMessageAudio = await processBase64VoiceMessage();

    return VoiceMessage(
      fromWho: FromWho.other,
      dateTime: timestamp,
      location: voiceMessageAudio.path,
    );
  }

  /// Transform base64 string to MP3 audio.
  Future<File> processBase64VoiceMessage() async {
    if (audioBase64 == null) {
      throw Exception(
        'audioBase64 can\'t be null when calling processBase64VoiceMessage()',
      );
    }

    // Decode file.
    Uint8List bytes = base64Decode(audioBase64!);

    // Get temporary directory.
    final Directory tempDir = await getTemporaryDirectory();
    String tempPath = tempDir.path;

    // Create file
    final String filePath =
        '$tempPath/audio_${timestamp.day}_${timestamp.hour}_${timestamp.minute}_${timestamp.second}';
    File file = File(filePath);

    await file.writeAsBytes(bytes);

    return file;
  }
}
