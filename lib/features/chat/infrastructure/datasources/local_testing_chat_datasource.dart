import 'package:yes_no_app/features/chat/domain/domain.dart';

class LocalTestingChatDatasource extends ChatDatasource {
  @override
  Future<List<Message>> processTextMessage(TextMessage message) async {
    return [
      TextMessage(
        fromWho: FromWho.other,
        text: 'Texto Recibido',
        dateTime: DateTime.now(),
      ),
    ];
  }

  @override
  Future<List<Message>?> processVoiceMessage(VoiceMessage message) async {
    return [
      VoiceMessage(
        title: 'Respuesta Teacher',
        location: message.location,
        fromWho: FromWho.other,
        dateTime: DateTime.now()
      ),
    ];
  }
}
