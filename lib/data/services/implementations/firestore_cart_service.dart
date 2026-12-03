import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/services/interfaces/cart_service.dart';

class FirestoreCartService implements CartService {
  final FirebaseFirestore _db;
  FirestoreCartService(this._db);

  // Cart lives at users/<login>/cart/<clothingId>. Using the clothing id as the
  // document id means adding the same item twice overwrites instead of duplicating.
  @override
  Future<void> add(String login, Clothing item) => _db
      .collection('users')
      .doc(login)
      .collection('cart')
      .doc(item.id)
      .set(item.toMap());
}
