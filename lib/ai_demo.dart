import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class AIdemo extends StatefulWidget {
  const AIdemo({super.key});

  @override
  State<AIdemo> createState() => _AIdemoState();
}

class _AIdemoState extends State<AIdemo> {
  Gemini gemini = Gemini.instance;
  List<ChatMessage> messages = [];
  ChatUser currentUser = ChatUser(firstName: "user", id: '0');
  ChatUser geminiUser = ChatUser(firstName: "Gemini", id: '1');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI App"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: _buildUI(),
    );
  }

  Widget _buildUI() {
    return DashChat(
      currentUser: currentUser,
      onSend: _sendMessage,
      messages: messages,
    );
  }

  void _sendMessage(ChatMessage chatMessage) {
  setState(() {
    messages = [chatMessage, ...messages];
  });

  try {
    String question = chatMessage.text ?? '';

   
    gemini.prompt(parts: [Part.text(question)]);

    
    gemini.streamGenerateContent(question).listen((event) {
      String response = event.content?.parts
              ?.map((part) {
                if (part is TextPart) {
                  return part.text;
                }
                
                return '';
              })
              .join(' ') ??
          '';

      if (messages.isNotEmpty && messages.first.user == geminiUser) {
       
        setState(() {
          messages.first = ChatMessage(
            user: geminiUser,
            createdAt: messages.first.createdAt,
            text: '${messages.first.text}$response',
          );
        });
      } else {
     
        ChatMessage message = ChatMessage(
          user: geminiUser,
          createdAt: DateTime.now(),
          text: response,
        );

        setState(() {
          messages = [message, ...messages];
        });
      }
    });
  } catch (e) {
    debugPrint("Error: $e");
  }
}
}