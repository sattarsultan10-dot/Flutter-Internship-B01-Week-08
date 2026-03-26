import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  final String chatId;
  const ChatPage({super.key, required this.chatId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat Page")),
      body: Center(child: Text("Opened Chat: $chatId")),
    );
  }
}
