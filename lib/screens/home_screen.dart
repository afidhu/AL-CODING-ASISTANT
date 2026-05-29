import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
            child: Obx(
                  () => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: aiController.messages.length,
                itemBuilder: (context, index) {

                  final msg = aiController.messages[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: msg.isUser
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// AI AVATAR
                        if (!msg.isUser)
                          const CircleAvatar(
                            radius: 18,
                            backgroundColor: Color(0xff2563EB),
                            child: Icon(
                              Icons.smart_toy,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),

                        if (!msg.isUser)
                          const SizedBox(width: 8),

                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),

                            decoration: BoxDecoration(

                              gradient: msg.isUser
                                  ? const LinearGradient(
                                colors: [
                                  Color(0xff2563EB),
                                  Color(0xff3B82F6),
                                ],
                              )
                                  : null,

                              color: msg.isUser
                                  ? null
                                  : const Color(0xff1E293B),

                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(18),
                                topRight: const Radius.circular(18),
                                bottomLeft: Radius.circular(
                                  msg.isUser ? 18 : 0,
                                ),
                                bottomRight: Radius.circular(
                                  msg.isUser ? 0 : 18,
                                ),
                              ),

                              border: Border.all(
                                color: Colors.white10,
                              ),
                            ),

                            child: SelectableText(
                              msg.text,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),

                        /// USER AVATAR
                        if (msg.isUser)
                          const SizedBox(width: 8),

                        if (msg.isUser)
                          const CircleAvatar(
                            radius: 18,
                            backgroundColor: Color(0xff7C3AED),
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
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

                      contentPadding:
                      const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),

                    onFieldSubmitted: (_) {

                      final text =
                      userInput.text.trim();

                      if (text.isEmpty) return;

                      aiController.streamAi(text);

                      userInput.clear();
                    },
                  ),
                ),

                const SizedBox(width: 10),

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

                      final text =
                      userInput.text.trim();

                      if (text.isEmpty) return;

                      aiController.streamAi(text);

                      userInput.clear();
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