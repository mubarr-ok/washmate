import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/laundry_model.dart';

class LaundryService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  CollectionReference get laundries =>
      _firestore.collection('laundries');

  Stream<List<LaundryModel>> getLaundries() {

    return laundries.snapshots().map(
      (snapshot) {

        return snapshot.docs.map((doc) {

          final data =
              doc.data()
                  as Map<String, dynamic>;

          return LaundryModel.fromJson({
            ...data,
            'id': doc.id,
          });

        }).toList();
      },
    );
  }

  Future<LaundryModel?> getLaundryById(
      String laundryId) async {

    final doc =
        await laundries.doc(laundryId).get();

    if (!doc.exists) return null;

    return LaundryModel.fromJson({

      ...(doc.data()
          as Map<String, dynamic>),

      'id': doc.id,
    });
  }
}