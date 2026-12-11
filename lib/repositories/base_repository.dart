import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class BaseRepository {

  FirebaseFirestore get firestore =>
      FirebaseFirestore.instance;

  FirebaseAuth get auth =>
      FirebaseAuth.instance;

  User? get currentUser =>
      auth.currentUser;

  String get currentUserId =>
      currentUser?.uid ?? '';
}