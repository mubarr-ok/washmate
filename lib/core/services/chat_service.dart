import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>>
      getChatRooms(
          String customerId) {

    return _firestore
        .collection('chat_rooms')
        .where(
          'customerId',
          isEqualTo: customerId,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((e) => e.data())
          .toList();
    });
  }

  Stream<List<Map<String, dynamic>>>
      getMessages(
          String roomId) {

    return _firestore
        .collection('chat_rooms')
        .doc(roomId)
        .collection('messages')
        .orderBy('createdAt')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((e) => e.data())
          .toList();
    });
  }

  Future<void> sendMessage({
    required String roomId,
    required String senderId,
    required String message,
  }) async {

    final messageRef =
        _firestore
            .collection('chat_rooms')
            .doc(roomId)
            .collection('messages')
            .doc();

    await messageRef.set({

      'messageId': messageRef.id,

      'senderId': senderId,

      'message': message,

      'createdAt':
          FieldValue.serverTimestamp(),
    });
  }
}