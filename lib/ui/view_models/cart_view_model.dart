import 'package:flutter/foundation.dart';
import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/repositories/cart_repository.dart';


class CartViewModel extends ChangeNotifier {
  final CartRepository _repo;
  final String _login;
  CartViewModel(this._repo, this._login);

  List<Clothing> _items = [];
  bool _isLoading = false;
  String? _error;

  List<Clothing> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Derived value: computed on read, so it can never go out of sync with _items
  double get total => _items.fold<double>(0, (sum, i) => sum + i.price);

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _repo.getAll(_login);
    } catch (e) {
      debugPrint('Loading cart failed: $e');
      _error = 'Impossible de charger le panier';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> add(Clothing item) async {
    try {
      await _repo.add(_login, item);
      if (!_items.any((i) => i.id == item.id)) {
        _items = [..._items, item];
        notifyListeners();
      }
      return true;
    } catch (e) {
      debugPrint('Add to cart failed: $e');
      return false;
    }
  }

  Future<void> remove(Clothing item) async {
    try {
      await _repo.remove(_login, item.id);
      // Only touch local state after the database confirmed
      _items = _items.where((i) => i.id != item.id).toList();
      notifyListeners(); // the list and the total both rebuild (AC#3)
    } catch (e) {
      debugPrint('Remove from cart failed: $e');
    }
  }
}
