import 'package:tp2/data/models/clothing.dart';

abstract class CartService {
  Future<void> add(String login, Clothing item);
}
