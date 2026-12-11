import 'package:flutter/material.dart';

import '../models/laundry_model.dart';
import '../repositories/laundry_repository.dart';

class LaundryViewModel
    extends ChangeNotifier {

  final LaundryRepository
      _repository =
          LaundryRepository();

  List<LaundryModel>
      _laundries = [];

  List<LaundryModel>
      get laundries =>
          _laundries;

  bool _isLoading = false;

  bool get isLoading =>
      _isLoading;

  Future<void>
      loadLaundries() async {

    _isLoading = true;

    notifyListeners();

    _repository
        .getLaundries()
        .listen((data) {

      _laundries = data;

      _isLoading = false;

      notifyListeners();
    });
  }
}