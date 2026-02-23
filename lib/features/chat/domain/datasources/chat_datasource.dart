import 'package:yes_no_app/features/chat/domain/domain.dart';

abstract class ChatDatasource {
  Future<List<Message>?> processTextMessage(TextMessage message);
  Future<List<Message>?> processVoiceMessage(VoiceMessage message);
}
