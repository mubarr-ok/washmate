import '../models/notification_model.dart';
import 'base_repository.dart';

class NotificationRepository
    extends BaseRepository {

  Stream<List<NotificationModel>>
      getNotifications() {

    return firestore
        .collection('notifications')
        .where(
          'userId',
          isEqualTo: currentUserId,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return NotificationModel.fromJson({
          ...doc.data(),
          'notificationId': doc.id,
        });

      }).toList();
    });
  }
}