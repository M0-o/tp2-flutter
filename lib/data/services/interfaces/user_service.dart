

import 'package:tp2/data/models/app_user.dart';

abstract class UserService {
  Future<bool> login(String login, String password);
  Future<AppUser?> getUser(String login);
  Future<void> updateUser(AppUser user);
}
