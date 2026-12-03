import '../services/user_service.dart';

class UserRepository {
  final UserService _service;
  UserRepository(this._service);

  Future<bool> login(String login, String password) =>
      _service.login(login, password);
}
