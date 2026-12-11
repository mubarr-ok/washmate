import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>>
      getNotifications(
          String userId) {

    return _firestore
        .collection('notifications')
        .where(
          'userId',
          isEqualTo: userId,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((e) => e.data())
          .toList();
    });
  }
}