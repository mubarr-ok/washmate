import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/user_model.dart';

class UserService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  CollectionReference get users =>
      firestore.collection('users');

  Future<void> createUser(
      UserModel user) async {

    await users
        .doc(user.uid)
        .set(user.toJson());
  }

  Future<UserModel?> getUser(
      String uid) async {

    final doc =
        await users.doc(uid).get();

    if (!doc.exists) {
      return null;
    }

    return UserModel.fromJson(
      doc.data()
          as Map<String,dynamic>,
    );
  }

  Future<void> updateUser(
      UserModel user) async {

    await users
        .doc(user.uid)
        .update(user.toJson());
  }

  Future<void> deleteUser(
      String uid) async {

    await users.doc(uid).delete();
  }
}