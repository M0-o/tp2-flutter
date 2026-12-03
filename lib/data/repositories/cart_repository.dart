import 'package:tp2/data/services/interfaces/cart_service.dart';
import 'package:tp2/data/models/clothing.dart';


class CartRepository {
  final CartService _service;
  CartRepository(this._service);

  Future<void> add(String login, Clothing item) => _service.add(login, item);
}
