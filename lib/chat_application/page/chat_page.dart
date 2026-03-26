import 'dart:async';
import 'package:advance_firebase_realtime_apps/chat_application/model/message_model.dart';
import 'package:advance_firebase_realtime_apps/chat_application/service/chat_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final ChatService service = ChatService();

  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  Timer? typingTimer;

  String chatId = "chat123";
  String currentuser = "user2";
  String otheruser = "user1";

  @override
  void initState() {
    super.initState();

    firestore.collection("users").doc(currentuser).set({
      "online": true,
    }, SetOptions(merge: true));
  }

  @override
  void dispose() {
    firestore.collection("users").doc(currentuser).update({
      "online": false,
      "lastSeen": FieldValue.serverTimestamp(),
      "typing": false,
    });

    typingTimer?.cancel();
    messageController.dispose();
    scrollController.dispose();

    super.dispose();
  }

  Future<void> sendMessage() async {
    if (messageController.text.trim().isEmpty) return;

    Message message = Message(
      senderid: currentuser,
      text: messageController.text.trim(),
      timestamp: Timestamp.now(),
    );

    await service.sendMessage(chatId, message);

    await firestore.collection("users").doc(currentuser).set({
      "typing": false,
    }, SetOptions(merge: true));

    messageController.clear();

    Future.delayed(const Duration(milliseconds: 200), () {
      if (scrollController.hasClients) {
        scrollController.jumpTo(scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Chat"),

            /// ONLINE STATUS of Users
            StreamBuilder<DocumentSnapshot>(
              stream: firestore.collection("users").doc(otheruser).snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox();

                final data = snapshot.data!.data() as Map<String, dynamic>?;

                bool online = data?["online"] ?? false;

                return Text(
                  online ? "Online" : "Offline",
                  style: const TextStyle(fontSize: 12),
                );
              },
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          /// MESSAGE LIST
          Expanded(
            child: StreamBuilder<List<Message>>(
              stream: service.getMessage(chatId),

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final messages = snapshot.data!;

                return ListView.builder(
                  controller: scrollController,
                  itemCount: messages.length,

                  itemBuilder: (context, index) {
                    final message = messages[index];

                    bool isMe = message.senderid == currentuser;

                    String time = DateFormat(
                      'hh:mm a',
                    ).format(message.timestamp.toDate());

                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,

                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: isMe ? Colors.blue : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              message.text,
                              style: TextStyle(
                                color: isMe ? Colors.white : Colors.black,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              time,
                              style: TextStyle(
                                fontSize: 10,
                                color: isMe ? Colors.white70 : Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          /// TYPING INDICATOR
          StreamBuilder<DocumentSnapshot>(
            stream: firestore.collection("users").doc(otheruser).snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox();

              final data = snapshot.data!.data() as Map<String, dynamic>?;

              bool typing = data?["typing"] ?? false;

              return typing
                  ? const Padding(
                      padding: EdgeInsets.all(10),
                      child: Text("User is typing..."),
                    )
                  : const SizedBox();
            },
          ),

          /// MESSAGE INPUT
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8),

                  child: TextField(
                    controller: messageController,

                    decoration: const InputDecoration(
                      hintText: "Type message...",
                      border: OutlineInputBorder(),
                    ),

                    onChanged: (value) {
                      firestore.collection('users').doc(currentuser).set({
                        "typing": true,
                      }, SetOptions(merge: true));

                      typingTimer?.cancel();

                      typingTimer = Timer(const Duration(seconds: 3), () {
                        firestore.collection('users').doc(currentuser).set({
                          "typing": false,
                        }, SetOptions(merge: true));
                      });
                    },
                  ),
                ),
              ),

              IconButton(icon: const Icon(Icons.send), onPressed: sendMessage),
            ],
          ),
        ],
      ),
    );
  }
}
