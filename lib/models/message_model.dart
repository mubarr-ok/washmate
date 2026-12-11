import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {

  final String messageId;

  final String roomId;

  final String senderId;

  final String message;

  final String messageType;

  final Timestamp? sentAt;

  MessageModel({
    required this.messageId,
    required this.roomId,
    required this.senderId,
    required this.message,
    required this.messageType,
    this.sentAt,
  });

  factory MessageModel.fromJson(
      Map<String, dynamic> json) {

    return MessageModel(
      messageId:
          json['messageId'] ?? '',

      roomId:
          json['roomId'] ?? '',

      senderId:
          json['senderId'] ?? '',

      message:
          json['message'] ?? '',

      messageType:
          json['messageType'] ?? 'text',

      sentAt:
          json['sentAt'],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'messageId': messageId,
      'roomId': roomId,
      'senderId': senderId,
      'message': message,
      'messageType': messageType,
      'sentAt': sentAt,
    };
  }
}