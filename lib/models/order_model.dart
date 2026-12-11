import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {

  final String orderId;

  final String userId;

  final String laundryId;

  final String pickupAddress;

  final String status;

  final double subtotal;

  final double serviceFee;

  final double total;

  final Timestamp? createdAt;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.laundryId,
    required this.pickupAddress,
    required this.status,
    required this.subtotal,
    required this.serviceFee,
    required this.total,
    this.createdAt,
  });

  factory OrderModel.fromJson(
      Map<String, dynamic> json) {

    return OrderModel(
      orderId:
          json['orderId'] ?? '',

      userId:
          json['userId'] ?? '',

      laundryId:
          json['laundryId'] ?? '',

      pickupAddress:
          json['pickupAddress'] ?? '',

      status:
          json['status'] ?? '',

      subtotal:
          (json['subtotal'] ?? 0)
              .toDouble(),

      serviceFee:
          (json['serviceFee'] ?? 0)
              .toDouble(),

      total:
          (json['total'] ?? 0)
              .toDouble(),

      createdAt:
          json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'orderId': orderId,
      'userId': userId,
      'laundryId': laundryId,
      'pickupAddress':
          pickupAddress,
      'status': status,
      'subtotal': subtotal,
      'serviceFee': serviceFee,
      'total': total,
      'createdAt': createdAt,
    };
  }
}