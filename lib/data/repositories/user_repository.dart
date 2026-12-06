import 'package:tp2/data/models/app_user.dart';
import 'package:tp2/data/services/interfaces/user_service.dart';


class UserRepository {
  final UserService _service;
  UserRepository(this._service);

  Future<bool> login(String login, String password) =>
      _service.login(login, password);
  Future<AppUser?> getUser(String login) => _service.getUser(login);
  Future<void> updateUser(AppUser user) => _service.updateUser(user);
}
