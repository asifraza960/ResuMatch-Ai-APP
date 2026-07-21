import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String get baseUrl {
    try {
      return dotenv.env['API_BASE_URL'] ?? 'http://10.0.2.2:3000';
    } catch (e) {
      // If dotenv not initialized, use default
      return 'http://10.0.2.2:3000';
    }
  }

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 60);
  static const Duration sendTimeout = Duration(seconds: 30);

  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);
}
