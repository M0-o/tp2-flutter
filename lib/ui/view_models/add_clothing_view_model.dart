import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/data/repositories/clothes_repository.dart';
import 'package:tp2/data/repositories/clothing_classifier_repository.dart';

class AddClothingViewModel extends ChangeNotifier {
  final ClothesRepository _clothesRepository;
  final ClothingClassifierRepository _classifierRepository;

  AddClothingViewModel(this._clothesRepository, this._classifierRepository);

  bool _isClassifying = false;
  bool _isSaving = false;
  String? _error;

  bool get isClassifying => _isClassifying;
  bool get isSaving => _isSaving;
  String? get error => _error;

  Future<String?> classify(Uint8List imageBytes, String mimeType) async {
    _isClassifying = true;
    _error = null;
    notifyListeners();
    try {
      return await _classifierRepository.classify(imageBytes, mimeType);
    } catch (e) {
      debugPrint('Classification failed: $e');
      _error = 'Impossible de détecter la catégorie, réessayez';
      return null;
    } finally {
      _isClassifying = false;
      notifyListeners();
    }
  }

  Future<Clothing?> save({
    required Uint8List imageBytes,
    required String mimeType,
    required String title,
    required String category,
    required String size,
    required String brand,
    required double price,
  }) async {
    _isSaving = true;
    _error = null;
    notifyListeners();
    try {
      final item = Clothing(
        id: '',
        title: title,
        category: category,
        size: size,
        brand: brand,
        imageUrl: 'data:$mimeType;base64,${base64Encode(imageBytes)}',
        price: price,
      );
      return await _clothesRepository.add(item);
    } catch (e) {
      debugPrint('Saving clothing failed: $e');
      _error = 'Impossible d\'enregistrer le vêtement';
      return null;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}
