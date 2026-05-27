

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../networks/api_services.dart';
import 'package:http/http.dart' as http;


class AiController extends GetxController {
  final  apiServices =ApiServices();

  var userText = ''.obs;
  Future<dynamic> streamAi(String userQn) async {

    final request = http.Request(
      'POST',
      Uri.parse('http://127.0.0.1:8000/chats/'),
    );

    request.headers['Content-Type'] = 'application/json';

    request.body = jsonEncode({
      "message": userQn
    });

    final response = await request.send();

    response.stream
        .transform(utf8.decoder)
        .listen((chunk) {

          userText.value += chunk;
      print(chunk);

    });
  }

  Future<dynamic> getAiResponse() async{

    try{
      final response = await apiServices.dio.post('/chats/',data: {"message":"what is ai"},options:   Options(
        responseType: ResponseType.stream,
      ),);

      if(response.statusCode == 200 || response.statusCode ==201){
        final stream = response.data.stream;

        stream.listen((chunk) {

          final text = utf8.decode(chunk);

           print(text);
        });
      }
      else{
        debugPrint('response is ${response}');
      }
    } catch(e){
      debugPrint('internal server error at :: ${e}');
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    // streamAi();
  }
}
