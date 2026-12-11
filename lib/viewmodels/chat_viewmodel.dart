import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/chat_room_model.dart';
import '../models/message_model.dart';
import '../repositories/chat_repository.dart';

class ChatViewModel extends ChangeNotifier {
  final ChatRepository _repository = ChatRepository();

  List<ChatRoomModel> _rooms = [];
  List<ChatRoomModel> get rooms => _rooms;

  List<MessageModel> _messages = [];
  List<MessageModel> get messages => _messages;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // ─── Load daftar chat rooms milik user ───────────────────────────────────
  Future<void> loadRooms() async {
    _isLoading = true;
    notifyListeners();

    _repository.getRooms().listen((data) {
      _rooms = data;
      _isLoading = false;
      notifyListeners();
    });
  }

  // ─── Load pesan dalam satu room ──────────────────────────────────────────
  Future<void> loadMessages(String roomId) async {
    _repository.getMessages(roomId).listen((data) {
      _messages = data;
      notifyListeners();
    });
  }

  // ─── Kirim pesan ─────────────────────────────────────────────────────────
  Future<void> sendMessage(MessageModel message) async {
    await _repository.sendMessage(message);

    // Update lastMessage di chat room
    await FirebaseFirestore.instance
        .collection('chat_rooms')
        .doc(message.roomId)
        .update({
      'lastMessage': message.message,
      'lastMessageTime': message.sentAt,
    });
  }

  // ─── Buat atau ambil support room ────────────────────────────────────────
  Future<ChatRoomModel> getOrCreateSupportRoom(String userId) async {
    final firestore = FirebaseFirestore.instance;

    // Cek apakah room sudah ada
    final existing = await firestore
        .collection('chat_rooms')
        .where('customerId', isEqualTo: userId)
        .where('laundryId', isEqualTo: 'support')
        .limit(1)
        .get();

    if (existing.docs.isNotEmpty) {
      final doc = existing.docs.first;
      return ChatRoomModel.fromJson({...doc.data(), 'roomId': doc.id});
    }

    // Buat room baru
    final ref = firestore.collection('chat_rooms').doc();
    final newRoom = ChatRoomModel(
      roomId: ref.id,
      customerId: userId,
      laundryId: 'support',
      lastMessage: '',
      lastMessageTime: Timestamp.now(),
    );

    await ref.set(newRoom.toJson());
    return newRoom;
  }
}