import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/services/interfaces/cart_service.dart';


class FirestoreCartService implements CartService {
  final FirebaseFirestore _db;
  FirestoreCartService(this._db);

  CollectionReference<Map<String, dynamic>> _cart(String login) =>
      _db.collection('users').doc(login).collection('cart');

  @override
  Future<List<Clothing>> getAll(String login) async {
    final snap = await _cart(login).get();
    return snap.docs.map((d) => Clothing.fromMap(d.id, d.data())).toList();
  }

  @override
  Future<void> add(String login, Clothing item) =>
      _cart(login).doc(item.id).set(item.toMap());

  @override
  Future<void> remove(String login, String clothingId) =>
      _cart(login).doc(clothingId).delete();
}
