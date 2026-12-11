import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/laundry_model.dart';
import '../models/order_model.dart';
import '../models/service_model.dart';
import '../repositories/order_repository.dart';
import '../repositories/auth_repository.dart';

class BookingViewModel extends ChangeNotifier {
  final OrderRepository _orderRepository = OrderRepository();
  final AuthRepository _authRepository = AuthRepository();

  // ── State ──────────────────────────────────────────────────────────────────
  LaundryModel? _selectedLaundry;
  LaundryModel? get selectedLaundry => _selectedLaundry;

  List<ServiceModel> _services = [];
  List<ServiceModel> get services => _services;

  // Map<serviceId, quantity>
  final Map<String, int> _selectedServices = {};
  Map<String, int> get selectedServices => _selectedServices;

  String _pickupAddress = '';
  String get pickupAddress => _pickupAddress;

  double _pickupLat = 0;
  double _pickupLng = 0;
  double get pickupLat => _pickupLat;
  double get pickupLng => _pickupLng;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  static const double _serviceFee = 2000;

  // ── Setup laundry yang dipilih ─────────────────────────────────────────────
  void setLaundry(LaundryModel laundry) {
    _selectedLaundry = laundry;
    _selectedServices.clear();
    notifyListeners();
  }

  // ── Load services dari subcollection Firestore ────────────────────────────
  Future<void> loadServices(String laundryId) async {
    try {
      _isLoading = true;
      notifyListeners();

      final snapshot = await FirebaseFirestore.instance
          .collection('laundries')
          .doc(laundryId)
          .collection('services')
          .where('isAvailable', isEqualTo: true)
          .get();

      _services = snapshot.docs.map((doc) {
        return ServiceModel.fromJson({...doc.data(), 'serviceId': doc.id});
      }).toList();
    } catch (e) {
      _errorMessage = 'Gagal memuat layanan: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ── Tambah / kurangi quantity service ─────────────────────────────────────
  void incrementService(String serviceId) {
    _selectedServices[serviceId] = (_selectedServices[serviceId] ?? 0) + 1;
    notifyListeners();
  }

  void decrementService(String serviceId) {
    final current = _selectedServices[serviceId] ?? 0;
    if (current <= 1) {
      _selectedServices.remove(serviceId);
    } else {
      _selectedServices[serviceId] = current - 1;
    }
    notifyListeners();
  }

  int getQty(String serviceId) => _selectedServices[serviceId] ?? 0;

  // ── Hitung total ──────────────────────────────────────────────────────────
  double get subtotal {
    double total = 0;
    for (final entry in _selectedServices.entries) {
      final service = _services.firstWhere(
        (s) => s.serviceId == entry.key,
        orElse: () => ServiceModel(
          serviceId: '',
          name: '',
          pricePerKg: 0,
          estimatedHour: 0,
          isAvailable: false,
        ),
      );
      total += service.pricePerKg * entry.value;
    }
    return total;
  }

  double get serviceFee => _serviceFee;
  double get total => subtotal + _serviceFee;

  bool get hasSelectedServices => _selectedServices.isNotEmpty;

  // ── Set pickup location ───────────────────────────────────────────────────
  void setPickupLocation({
    required String address,
    required double lat,
    required double lng,
  }) {
    _pickupAddress = address;
    _pickupLat = lat;
    _pickupLng = lng;
    notifyListeners();
  }

  // ── Buat order ke Firestore ───────────────────────────────────────────────
  Future<bool> createOrder() async {
    if (_selectedLaundry == null) {
      _errorMessage = 'Laundry belum dipilih.';
      notifyListeners();
      return false;
    }
    if (!hasSelectedServices) {
      _errorMessage = 'Pilih minimal satu layanan.';
      notifyListeners();
      return false;
    }
    if (_pickupAddress.isEmpty) {
      _errorMessage = 'Alamat pickup belum diisi.';
      notifyListeners();
      return false;
    }

    try {
      _isLoading = true;
      notifyListeners();

      final userId = _authRepository.currentUserId;
      final orderId = DateTime.now().millisecondsSinceEpoch.toString();

      final order = OrderModel(
        orderId: orderId,
        userId: userId,
        laundryId: _selectedLaundry!.id,
        pickupAddress: _pickupAddress,
        status: 'requested',
        subtotal: subtotal,
        serviceFee: serviceFee,
        total: total,
        createdAt: Timestamp.now(),
      );

      await _orderRepository.createOrder(order);

      // Reset state setelah berhasil
      _reset();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal membuat order: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _reset() {
    _selectedServices.clear();
    _pickupAddress = '';
    _pickupLat = 0;
    _pickupLng = 0;
  }

  void clearError() {
    _errorMessage = null;
  }
}