import 'package:cloud_firestore/cloud_firestore.dart';

class PromoModel {

  final String promoId;

  final String title;

  final String description;

  final String imageUrl;

  final int discountPercent;

  final bool isActive;

  final Timestamp? expiredAt;

  PromoModel({
    required this.promoId,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.discountPercent,
    required this.isActive,
    this.expiredAt,
  });

  factory PromoModel.fromJson(
      Map<String, dynamic> json) {

    return PromoModel(
      promoId:
          json['promoId'] ?? '',

      title:
          json['title'] ?? '',

      description:
          json['description'] ?? '',

      imageUrl:
          json['imageUrl'] ?? '',

      discountPercent:
          json['discountPercent'] ?? 0,

      isActive:
          json['isActive'] ?? false,

      expiredAt:
          json['expiredAt'],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'promoId': promoId,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'discountPercent': discountPercent,
      'isActive': isActive,
      'expiredAt': expiredAt,
    };
  }
}