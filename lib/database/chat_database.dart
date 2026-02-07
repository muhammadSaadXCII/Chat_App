import 'package:cloud_firestore/cloud_firestore.dart';

class ChatDatabase {
  final _firestore = FirebaseFirestore.instance;

  Future sendMessage(
    String? senderId,
    String? senderEmail,
    String? receiverId,
    String message,
  ) async {
    final Timestamp time = Timestamp.now();

    List userIds = [senderId, receiverId];
    userIds.sort();
    String chatId = userIds.join("_");

    Map<String, dynamic> chat = {
      "senderId": senderId,
      "senderEmail": senderEmail,
      "receiverId": receiverId,
      "time": time,
      "message": message,
    };

    _firestore
        .collection("chat_rooms")
        .doc(chatId)
        .collection("messages")
        .add(chat);
  }

  Stream<QuerySnapshot> receiveMessage(String? userId, String? otherUserId) {
    List userIds = [userId, otherUserId];
    userIds.sort();
    String chatId = userIds.join("_");

    return _firestore
        .collection("chat_rooms")
        .doc(chatId)
        .collection("messages")
        .orderBy("time", descending: false)
        .snapshots();
  }
}
