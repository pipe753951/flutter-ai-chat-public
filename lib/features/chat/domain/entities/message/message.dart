enum FromWho { me, other }

abstract class Message {
  /// Person from the message was sended.
  final FromWho fromWho;

  /// [Datetime] when message was sended.
  final DateTime dateTime;

  /// [bool] that indicates if this message was readed.
  /// If [fromWho] is [FromWho.other], this value will be ignored.
  final bool wasProcessed;

  Message({
    required this.fromWho,
    required this.dateTime,
    this.wasProcessed = false,
  });
}
