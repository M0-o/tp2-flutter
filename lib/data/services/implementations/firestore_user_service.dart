import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:tp2/data/services/interfaces/user_service.dart';

class FirestoreUserService implements UserService {
  final FirebaseFirestore _db;
  FirestoreUserService(this._db);

  @override
  Future<bool> login(String login, String password) async {
    if (login.isEmpty || password.isEmpty) return false;
    final doc = await _db.collection('Users').doc(login).get();

    return doc.exists && doc.data()?['password'] == password;
  }
}
