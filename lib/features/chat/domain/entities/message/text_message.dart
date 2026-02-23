import 'package:yes_no_app/features/chat/domain/entities/message/message.dart';

/// Text Message object.
class TextMessage extends Message {
  /// Text message content.
  final String text;

  TextMessage({
    required super.fromWho,
    required super.dateTime,
    super.wasProcessed,

    required this.text,
  });

  TextMessage copyWith({
    FromWho? fromWho,
    DateTime? dateTime,
    bool? wasProcessed,
    String? text,
  }) => TextMessage(
    fromWho: fromWho ?? this.fromWho,
    dateTime: dateTime ?? this.dateTime,
    wasProcessed: wasProcessed ?? this.wasProcessed,
    text: text ?? this.text,
  );
}
