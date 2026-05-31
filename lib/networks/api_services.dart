import 'package:dio/dio.dart';
class ApiServices {
  // static const String baseUrl ="http://192.168.1.3:8000";
  static const String baseUrl ="http://127.0.0.1:8000";
  // static const String chatUrl ="$baseUrl/chats/";http://127.0.0.1:8000/api/generate/


    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      // connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 3),
      connectTimeout: const Duration(seconds: 60),
      // receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
      headers: {
        "Content-Type": "application/json",
      },

    ), );
}



