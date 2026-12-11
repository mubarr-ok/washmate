import '../models/order_model.dart';
import 'base_repository.dart';

class OrderRepository
    extends BaseRepository {

  Stream<List<OrderModel>>
      getOrders() {

    return firestore
        .collection('orders')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return OrderModel.fromJson({
          ...doc.data(),
          'orderId': doc.id,
        });

      }).toList();
    });
  }

  Stream<List<OrderModel>>
      getMyOrders() {

    return firestore
        .collection('orders')
        .where(
          'userId',
          isEqualTo: currentUserId,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return OrderModel.fromJson({
          ...doc.data(),
          'orderId': doc.id,
        });

      }).toList();
    });
  }

  Future<void> createOrder(
      OrderModel order) async {

    await firestore
        .collection('orders')
        .doc(order.orderId)
        .set(order.toJson());
  }

  Future<void> updateOrder(
      OrderModel order) async {

    await firestore
        .collection('orders')
        .doc(order.orderId)
        .update(order.toJson());
  }

  Future<void> deleteOrder(
      String orderId) async {

    await firestore
        .collection('orders')
        .doc(orderId)
        .delete();
  }
}