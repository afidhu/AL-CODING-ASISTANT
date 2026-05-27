import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/ai_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // final TextEditingController controller = TextEditingController();

  AiController aiController = Get.put(AiController());
TextEditingController userInput = TextEditingController();
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   // aiController.getAiResponse();
  //   aiController.streamAi();
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F172A),


      appBar: AppBar(
        backgroundColor: const Color(0xff1E293B),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Offline AI Coding Assistant',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      body: Column(
        children: [

          /// CHAT AREA
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// USER MESSAGE
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    margin: const EdgeInsets.only(bottom: 14),
                    constraints: const BoxConstraints(
                      maxWidth: 300,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xff2563EB),
                          Color(0xff3B82F6),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Text(
                      "How do I connect Flutter with Ollama?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                /// AI MESSAGE
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    margin: const EdgeInsets.only(bottom: 14),
                    constraints: const BoxConstraints(
                      maxWidth: 320,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xff1E293B),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white10,
                      ),
                    ),
                    child: Obx(()=> Text(
                      aiController.userText.value,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    )),
                  ),
                ),
              ],
            ),
          ),

          /// INPUT AREA
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            decoration: const BoxDecoration(
              color: Color(0xff1E293B),
            ),
            child: Row(
              children: [

                /// TEXT FIELD
                Expanded(
                  child: TextFormField(

                    controller: userInput,
                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(
                      hintText: "Ask anything...",
                      hintStyle: const TextStyle(
                        color: Colors.white54,
                      ),

                      filled: true,
                      fillColor: const Color(0xff0F172A),

                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                /// SEND BUTTON
                Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff2563EB),
                        Color(0xff7C3AED),
                      ],
                    ),
                  ),
                  child: IconButton(
                    onPressed: () {
                      aiController.streamAi(userInput.text);
                    },
                    icon: const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}