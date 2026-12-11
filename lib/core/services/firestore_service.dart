import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future getLaundries() async {

    return await firestore
        .collection("laundries")
        .get();
  }

  Future getOrders() async {

    return await firestore
        .collection("orders")
        .get();
  }
}