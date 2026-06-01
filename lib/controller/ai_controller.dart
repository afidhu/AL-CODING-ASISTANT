import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ChatMessage {
  String text;
  bool isUser;

  ChatMessage({
    required this.text,
    required this.isUser,
  });
}

class AiController extends GetxController {

  var messages = <ChatMessage>[].obs;

  Future<void> streamAi(String userQn) async {

    if (userQn.trim().isEmpty) return;

    // Add user message
    messages.add(
      ChatMessage(
        text: userQn,
        isUser: true,
      ),
    );

    // Add empty AI message
    messages.add(
      ChatMessage(
        text: '',
        isUser: false,
      ),
    );

    final aiIndex = messages.length - 1;

    try {

    final request = http.Request(
      'POST',
      Uri.parse('http://192.168.1.4:8000/api/generate/'),
    );

      request.headers['Content-Type'] = 'application/json';

      request.body = jsonEncode({
        "message": userQn
      });

      final response = await request.send();

      response.stream
          .transform(utf8.decoder)
          .listen((chunk) {

        messages[aiIndex].text += chunk;

        messages.refresh();

      });

    } catch (e) {

      messages[aiIndex].text =
      "Failed to get AI response";
print('error at :$e');
      messages.refresh();
    }
  }
  @override
  void onInit() {
    super.onInit();

    messages.add(
      ChatMessage(
        text: "Hello 👋 I'm your AI Coding Assistant. Ask me anything about Flutter, Django, Node.js, SQL, React, or programming.",
        isUser: false,
      ),
    );
  }
}