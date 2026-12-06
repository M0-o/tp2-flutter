import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tp2/data/models/app_user.dart';
import 'package:tp2/data/services/interfaces/user_service.dart';


class FirestoreUserService implements UserService {
  final FirebaseFirestore _db;
  FirestoreUserService(this._db);

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('Users');

  @override
  Future<bool> login(String login, String password) async {
    if (login.isEmpty || password.isEmpty) return false;
    final doc = await _users.doc(login).get();
    return doc.exists && doc.data()?['password'] == password;
  }

  @override
  Future<AppUser?> getUser(String login) async {
    final doc = await _users.doc(login).get();
    return doc.exists ? AppUser.fromMap(doc.id, doc.data()!) : null;
  }

  // update() only touches these fields, so the cart subcollection is untouched
  @override
  Future<void> updateUser(AppUser user) =>
      _users.doc(user.login).update(user.toMap());
}