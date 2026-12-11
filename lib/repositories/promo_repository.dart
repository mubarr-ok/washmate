import '../models/promo_model.dart';
import 'base_repository.dart';

class PromoRepository
    extends BaseRepository {

  Stream<List<PromoModel>>
      getPromos() {

    return firestore
        .collection('promos')
        .where(
          'isActive',
          isEqualTo: true,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return PromoModel.fromJson({
          ...doc.data(),
          'promoId': doc.id,
        });

      }).toList();
    });
  }
}