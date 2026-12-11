import '../models/review_model.dart';
import 'base_repository.dart';

class ReviewRepository
    extends BaseRepository {

  Stream<List<ReviewModel>>
      getReviews() {

    return firestore
        .collection('reviews')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return ReviewModel.fromJson({
          ...doc.data(),
          'reviewId': doc.id,
        });

      }).toList();
    });
  }

  Future<void> addReview(
      ReviewModel review) async {

    await firestore
        .collection('reviews')
        .doc(review.reviewId)
        .set(review.toJson());
  }
}