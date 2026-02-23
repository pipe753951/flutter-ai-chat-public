import 'package:yes_no_app/features/chat/domain/entities/message/message.dart';

/// Image Message object.
class ImageMessage extends Message {
  /// Url of the image message (local images aren't currently supported).
  final String imageUrl;

  ImageMessage({
    required super.fromWho,
    required super.dateTime,
    super.wasProcessed,

    required this.imageUrl,
  });

  ImageMessage copyWith({
    FromWho? fromWho,
    DateTime? dateTime,
    bool? wasProcessed,
    String? imageUrl,
  }) => ImageMessage(
    fromWho: fromWho ?? this.fromWho,
    dateTime: dateTime ?? this.dateTime,
    wasProcessed: wasProcessed ?? this.wasProcessed,
    imageUrl: imageUrl ?? this.imageUrl,
  );
}
