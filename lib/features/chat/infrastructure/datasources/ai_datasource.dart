import 'package:dio/dio.dart';

import 'package:yes_no_app/config/constants/environment.dart';

import 'package:yes_no_app/features/chat/domain/domain.dart';
import 'package:yes_no_app/features/chat/infrastructure/models/ai_model.dart';

class AiDatasource extends ChatDatasource {
  final Dio dio = Dio(
    BaseOptions(baseUrl: Environment.aiApiUrl),
  );

  @override
  Future<List<Message>?> processTextMessage(TextMessage message) async {
    final FormData requestFormData = FormData.fromMap({
      'session_id': 'abc456',
      'user_id': 'user_002',
      'user_name': 'pipe',
      'type': 'text',
      'message': message.text,
      'model': 1,
      'audio': '',
    });

    final response = await dio.post('', data: requestFormData);

    final AiModel aiModel = AiModel.fromJson(response.data);

    final responseMessage = await aiModel.toMessageEntity();

    return [responseMessage];
  }

  @override
  Future<List<Message>?> processVoiceMessage(VoiceMessage message) async {
    final FormData requestFormData = FormData.fromMap({
      'session_id': 'abc456',
      'user_id': 'user_002',
      'user_name': 'pipe',
      'type': 'audio',
      'message': '',
      'model': 1,
      'audio': MultipartFile.fromFileSync(
        message.location,
        filename: 'audio.mp3',
      ),
    });

    final response = await dio.post('', data: requestFormData);

    final AiModel aiModel = AiModel.fromJson(response.data[0]);

    final responseMessage = await aiModel.toMessageEntity();

    return [responseMessage];
  }
}
