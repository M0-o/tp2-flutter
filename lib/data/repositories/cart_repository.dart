

import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/services/interfaces/cart_service.dart';

class CartRepository {
  final CartService _service;
  CartRepository(this._service);

  Future<List<Clothing>> getAll(String login) => _service.getAll(login);
  Future<void> add(String login, Clothing item) => _service.add(login, item);
  Future<void> remove(String login, String clothingId) =>
      _service.remove(login, clothingId);
}
