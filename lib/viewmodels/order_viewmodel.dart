import 'package:flutter/material.dart';

import '../models/order_model.dart';
import '../repositories/order_repository.dart';

class OrderViewModel
    extends ChangeNotifier {

  final OrderRepository
      _repository =
          OrderRepository();

  List<OrderModel>
      _orders = [];

  List<OrderModel>
      get orders =>
          _orders;

  bool _isLoading = false;

  bool get isLoading =>
      _isLoading;

  Future<void>
      loadOrders() async {

    _isLoading = true;

    notifyListeners();

    _repository
        .getMyOrders()
        .listen((data) {

      _orders = data;

      _isLoading = false;

      notifyListeners();
    });
  }

  Future<void> createOrder(
      OrderModel order) async {

    await _repository
        .createOrder(order);

    notifyListeners();
  }

  Future<void> updateOrder(
      OrderModel order) async {

    await _repository
        .updateOrder(order);

    notifyListeners();
  }

  Future<void> deleteOrder(
      String id) async {

    await _repository
        .deleteOrder(id);

    notifyListeners();
  }
}