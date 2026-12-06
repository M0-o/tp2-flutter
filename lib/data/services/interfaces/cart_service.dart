

import 'package:tp2/data/models/clothing.dart';

abstract class CartService {
  Future<List<Clothing>> getAll(String login);
  Future<void> add(String login, Clothing item);
  Future<void> remove(String login, String clothingId);
}
