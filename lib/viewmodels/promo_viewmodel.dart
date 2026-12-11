import 'package:flutter/material.dart';

import '../models/promo_model.dart';
import '../repositories/promo_repository.dart';

class PromoViewModel extends ChangeNotifier {
  final PromoRepository _repository = PromoRepository();

  List<PromoModel> _promos = [];
  List<PromoModel> get promos => _promos;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadPromos() async {
    _isLoading = true;
    notifyListeners();

    _repository.getPromos().listen((data) {
      _promos = data;
      _isLoading = false;
      notifyListeners();
    });
  }
}