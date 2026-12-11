import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>>
      getReviews(
          String laundryId) {

    return _firestore
        .collection('reviews')
        .where(
          'laundryId',
          isEqualTo: laundryId,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((e) => e.data())
          .toList();
    });
  }
}