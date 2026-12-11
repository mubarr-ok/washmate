import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../repositories/auth_repository.dart';
import '../repositories/user_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();
  final UserRepository _userRepository = UserRepository();

  UserModel? _user;
  UserModel? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // ─── Cek apakah user sudah login sebelumnya ───────────────────────────────
  Future<bool> checkAuthState() async {
    final firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser == null) return false;

    _user = await _userRepository.getUser(firebaseUser.uid);
    notifyListeners();
    return _user != null;
  }

  // ─── Login ────────────────────────────────────────────────────────────────
  Future<bool> login(String email, String password) async {
    try {
      _setLoading(true);
      _clearError();

      final firebaseUser = await _authRepository.login(email, password);
      if (firebaseUser == null) {
        _setError('Login gagal. Coba lagi.');
        return false;
      }

      _user = await _userRepository.getUser(firebaseUser.uid);
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _setError(_mapFirebaseError(e.code));
      return false;
    } catch (_) {
      _setError('Terjadi kesalahan. Coba lagi.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ─── Register ─────────────────────────────────────────────────────────────
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);
      _clearError();

      final firebaseUser = await _authRepository.register(email, password);
      if (firebaseUser == null) {
        _setError('Register gagal. Coba lagi.');
        return false;
      }

      final newUser = UserModel(
        uid: firebaseUser.uid,
        name: name,
        email: email,
        phone: '',
        photoUrl: '',
        address: '',
        role: 'customer',
      );

      await _userRepository.createUser(newUser);

      _user = newUser;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _setError(_mapFirebaseError(e.code));
      return false;
    } catch (_) {
      _setError('Terjadi kesalahan. Coba lagi.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ─── Logout ───────────────────────────────────────────────────────────────
  Future<void> logout() async {
    await _authRepository.logout();
    _user = null;
    notifyListeners();
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
  void clearError() => _clearError();

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'Email tidak ditemukan.';
      case 'wrong-password':
        return 'Password salah.';
      case 'invalid-credential':
        return 'Email atau password salah.';
      case 'email-already-in-use':
        return 'Email sudah digunakan.';
      case 'weak-password':
        return 'Password minimal 6 karakter.';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba beberapa saat lagi.';
      default:
        return 'Terjadi kesalahan ($code).';
    }
  }
}