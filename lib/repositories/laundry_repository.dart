import '../models/laundry_model.dart';
import 'base_repository.dart';

class LaundryRepository
    extends BaseRepository {

  Stream<List<LaundryModel>>
      getLaundries() {

    return firestore
        .collection('laundries')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return LaundryModel.fromJson({
          ...doc.data(),
          'id': doc.id,
        });

      }).toList();
    });
  }

  Future<LaundryModel?>
      getLaundryById(
          String id) async {

    final doc =
        await firestore
            .collection('laundries')
            .doc(id)
            .get();

    if (!doc.exists) {
      return null;
    }

    return LaundryModel.fromJson({
      ...doc.data()!,
      'id': doc.id,
    });
  }
}