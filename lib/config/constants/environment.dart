import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String aiApiUrl = dotenv.env['AI_API_URL'] ?? '';
}
