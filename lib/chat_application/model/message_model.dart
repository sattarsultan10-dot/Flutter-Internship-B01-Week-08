import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  String text;
  String senderid;
  Timestamp timestamp;
  Message({
    required this.senderid,
    required this.text,
    required this.timestamp,
  });
  Map<String, dynamic> toMap() {
    return {"text": text, "senderid": senderid, "timestamp": timestamp};
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      senderid: map["senderid"],
      text: map["text"],
      timestamp: map["timestamp"],
    );
  }
}
