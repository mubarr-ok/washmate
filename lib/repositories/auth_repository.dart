import '../core/services/auth_service.dart';
import 'base_repository.dart';

class AuthRepository
    extends BaseRepository {

  final AuthService _service =
      AuthService();

  Future login(
      String email,
      String password) {

    return _service.login(
      email,
      password,
    );
  }

  Future register(
      String email,
      String password) {

    return _service.register(
      email,
      password,
    );
  }

  Future logout() {

    return _service.logout();
  }
}