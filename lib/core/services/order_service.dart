import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/order_model.dart';

class OrderService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  CollectionReference get orders =>
      firestore.collection('orders');

  Future<void> createOrder(
      OrderModel order) async {

    await orders
        .doc(order.orderId)
        .set(order.toJson());
  }

  Future<void> updateOrderStatus(
      String orderId,
      String status,
  ) async {

    await orders.doc(orderId).update({
      'status': status,
    });
  }

  Stream<List<OrderModel>>
      getOrders() {

    return orders
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return OrderModel.fromJson(
          doc.data()
              as Map<String,dynamic>,
        );

      }).toList();
    });
  }
}