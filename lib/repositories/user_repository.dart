import '../models/user_model.dart';
import 'base_repository.dart';

class UserRepository
    extends BaseRepository {

  Future<void> createUser(
      UserModel user) async {

    await firestore
        .collection('users')
        .doc(user.uid)
        .set(user.toJson());
  }

  Future<UserModel?> getUser(
      String uid) async {

    final doc =
        await firestore
            .collection('users')
            .doc(uid)
            .get();

    if (!doc.exists) {
      return null;
    }

    return UserModel.fromJson(
      doc.data()!,
    );
  }

  Future<void> updateUser(
      UserModel user) async {

    await firestore
        .collection('users')
        .doc(user.uid)
        .update(user.toJson());
  }

  Future<void> deleteUser(
      String uid) async {

    await firestore
        .collection('users')
        .doc(uid)
        .delete();
  }
}