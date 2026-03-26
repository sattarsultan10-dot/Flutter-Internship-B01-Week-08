import 'package:advance_firebase_realtime_apps/chat_application/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  Future<void> sendMessage(String chatId, Message message) async {
    await firestore
        .collection("chats")
        .doc(chatId)
        .collection("messages")
        .add(message.toMap());
  }

  Stream<List<Message>> getMessage(String chatid) {
    return firestore
        .collection("chats")
        .doc(chatid)
        .collection("messages")
        .orderBy("timestamp")
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => Message.fromMap(doc.data()))
              .toList();
        });
  }
}
