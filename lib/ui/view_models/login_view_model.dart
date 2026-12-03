import 'package:flutter/foundation.dart';

import '../../data/repositories/user_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final UserRepository _repo;
  LoginViewModel(this._repo);

  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Returns true if login succeeded. The view decides what to do next.
  Future<bool> login(String login, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final ok = await _repo.login(login, password);
    if (!ok) {
      _error = 'Login ou mot de passe incorrect';
      debugPrint('Login failed'); // AC#5
    }

    _isLoading = false;
    notifyListeners();
    return ok;
  }
}
