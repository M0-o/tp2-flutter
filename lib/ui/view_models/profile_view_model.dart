import 'package:flutter/foundation.dart';

import '../../data/models/app_user.dart';
import '../../data/repositories/user_repository.dart';

class ProfileViewModel extends ChangeNotifier {
  final UserRepository _repo;
  final String _login;
  ProfileViewModel(this._repo, this._login);

  AppUser? _user;
  String? _error;

  AppUser? get user => _user;
  String? get error => _error;

  Future<void> load() async {
    try {
      _user = await _repo.getUser(_login);
      if (_user == null) _error = 'Profil introuvable';
    } catch (e) {
      debugPrint('Loading profile failed: $e');
      _error = 'Impossible de charger le profil';
    }
    notifyListeners();
  }

  /// Returns true if saved. The view decides what to show.
  Future<bool> save(AppUser updated) async {
    try {
      await _repo.updateUser(updated);
      _user = updated;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Saving profile failed: $e');
      return false;
    }
  }
}
