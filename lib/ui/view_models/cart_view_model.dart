import 'package:flutter/foundation.dart';
import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/repositories/cart_repository.dart';



class CartViewModel extends ChangeNotifier {
  final CartRepository _repo;
  final String _login;
  CartViewModel(this._repo, this._login);

  final List<Clothing> _items = [];
  List<Clothing> get items => _items;

  /// Returns true if the item was saved. The view decides what to show.
  Future<bool> add(Clothing item) async {
    try {
      await _repo.add(_login, item);
      if (!_items.any((i) => i.id == item.id)) {
        _items.add(item);
        notifyListeners();
      }
      return true;
    } catch (e) {
      debugPrint('Add to cart failed: $e');
      return false;
    }
  }
}
