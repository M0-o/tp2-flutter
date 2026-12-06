import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/services/interfaces/clothes_service.dart';

class FirestoreClothesService implements ClothesService {
  final FirebaseFirestore _db;
  FirestoreClothesService(this._db);

  @override
  Future<List<Clothing>> getAll() async {
    final snap = await _db.collection('clothes').get();
    return snap.docs.map((d) => Clothing.fromMap(d.id, d.data())).toList();
  }

  @override
  Future<Clothing> add(Clothing item) async {
    final ref = _db.collection('clothes').doc();
    await ref.set(item.toMap());
    return Clothing(
      id: ref.id,
      title: item.title,
      category: item.category,
      size: item.size,
      brand: item.brand,
      imageUrl: item.imageUrl,
      price: item.price,
    );
  }
}
