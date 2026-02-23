import 'package:yes_no_app/features/chat/domain/entities/message/message.dart';

/// Voice Message object.
class VoiceMessage extends Message {
  /// [VoiceMessage] title.
  final String? title;

  /// Local location of the message (messages from URLs must be downloaded).
  final String location;

  VoiceMessage({
    required super.fromWho,
    required super.dateTime,
    super.wasProcessed,

    required this.location,
    this.title,
  });

  VoiceMessage copyWith({
    FromWho? fromWho,
    DateTime? dateTime,
    bool? wasProcessed,
    String? title,
    String? location,
  }) => VoiceMessage(
    fromWho: fromWho ?? this.fromWho,
    dateTime: dateTime ?? this.dateTime,
    wasProcessed: wasProcessed ?? this.wasProcessed,
    title: title ?? this.title,
    location: location ?? this.location,
  );
}
