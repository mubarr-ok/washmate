import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {

  final String notificationId;

  final String userId;

  final String title;

  final String message;

  final bool isRead;

  final Timestamp? createdAt;

  NotificationModel({
    required this.notificationId,
    required this.userId,
    required this.title,
    required this.message,
    required this.isRead,
    this.createdAt,
  });

  factory NotificationModel.fromJson(
      Map<String, dynamic> json) {

    return NotificationModel(
      notificationId:
          json['notificationId'] ?? '',

      userId:
          json['userId'] ?? '',

      title:
          json['title'] ?? '',

      message:
          json['message'] ?? '',

      isRead:
          json['isRead'] ?? false,

      createdAt:
          json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'notificationId':
          notificationId,
      'userId': userId,
      'title': title,
      'message': message,
      'isRead': isRead,
      'createdAt': createdAt,
    };
  }
}