import '../models/chat_room_model.dart';
import '../models/message_model.dart';
import 'base_repository.dart';

class ChatRepository
    extends BaseRepository {

  Stream<List<ChatRoomModel>>
      getRooms() {

    return firestore
        .collection('chat_rooms')
        .where(
          'customerId',
          isEqualTo: currentUserId,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return ChatRoomModel.fromJson({
          ...doc.data(),
          'roomId': doc.id,
        });

      }).toList();
    });
  }

  Stream<List<MessageModel>>
      getMessages(
          String roomId) {

    return firestore
        .collection('chat_rooms')
        .doc(roomId)
        .collection('messages')
        .orderBy('sentAt')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return MessageModel.fromJson({
          ...doc.data(),
          'messageId': doc.id,
        });

      }).toList();
    });
  }

  Future<void> sendMessage(
      MessageModel message) async {

    await firestore
        .collection('chat_rooms')
        .doc(message.roomId)
        .collection('messages')
        .doc(message.messageId)
        .set(message.toJson());
  }
}