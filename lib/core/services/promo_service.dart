import 'package:cloud_firestore/cloud_firestore.dart';

class PromoService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>>
      getPromos() {

    return _firestore
        .collection('promos')
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((e) => e.data())
          .toList();
    });
  }
}