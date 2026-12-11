import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoomModel {

  final String roomId;

  final String customerId;

  final String laundryId;

  final String lastMessage;

  final Timestamp? lastMessageTime;

  ChatRoomModel({
    required this.roomId,
    required this.customerId,
    required this.laundryId,
    required this.lastMessage,
    this.lastMessageTime,
  });

  factory ChatRoomModel.fromJson(
      Map<String, dynamic> json) {

    return ChatRoomModel(
      roomId:
          json['roomId'] ?? '',

      customerId:
          json['customerId'] ?? '',

      laundryId:
          json['laundryId'] ?? '',

      lastMessage:
          json['lastMessage'] ?? '',

      lastMessageTime:
          json['lastMessageTime'],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'roomId': roomId,
      'customerId': customerId,
      'laundryId': laundryId,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime,
    };
  }
}