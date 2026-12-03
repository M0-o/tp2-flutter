import 'package:flutter/foundation.dart';
import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/repositories/clothes_repository.dart';



class ClothesViewModel extends ChangeNotifier {
  final ClothesRepository _repo;
  ClothesViewModel(this._repo);

  List<Clothing> _clothes = [];
  bool _isLoading = false;
  String? _error;

  List<Clothing> get clothes => _clothes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _clothes = await _repo.getAll();
    } catch (e) {
      debugPrint('Loading clothes failed: $e');
      _error = 'Impossible de charger les vêtements';
    }
    _isLoading = false;
    notifyListeners();
  }
}
