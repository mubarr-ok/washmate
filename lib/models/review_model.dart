import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {

  final String reviewId;

  final String userId;

  final String laundryId;

  final double rating;

  final String comment;

  final Timestamp? createdAt;

  ReviewModel({
    required this.reviewId,
    required this.userId,
    required this.laundryId,
    required this.rating,
    required this.comment,
    this.createdAt,
  });

  factory ReviewModel.fromJson(
      Map<String, dynamic> json) {

    return ReviewModel(
      reviewId:
          json['reviewId'] ?? '',

      userId:
          json['userId'] ?? '',

      laundryId:
          json['laundryId'] ?? '',

      rating:
          (json['rating'] ?? 0)
              .toDouble(),

      comment:
          json['comment'] ?? '',

      createdAt:
          json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'reviewId': reviewId,
      'userId': userId,
      'laundryId': laundryId,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt,
    };
  }
}