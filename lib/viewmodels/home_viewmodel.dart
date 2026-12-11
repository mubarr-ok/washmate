import 'package:flutter/material.dart';

import '../models/laundry_model.dart';
import '../models/promo_model.dart';

import '../repositories/laundry_repository.dart';
import '../repositories/promo_repository.dart';

class HomeViewModel
    extends ChangeNotifier {

  final LaundryRepository
      _laundryRepository =
          LaundryRepository();

  final PromoRepository
      _promoRepository =
          PromoRepository();

  List<LaundryModel>
      nearbyLaundries = [];

  List<PromoModel>
      promos = [];

  Future<void> loadData() async {

    _laundryRepository
        .getLaundries()
        .listen((data) {

      nearbyLaundries =
          data;

      notifyListeners();
    });

    _promoRepository
        .getPromos()
        .listen((data) {

      promos = data;

      notifyListeners();
    });
  }
}