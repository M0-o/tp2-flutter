import 'dart:typed_data';

import 'package:tp2/data/services/interfaces/clothing_classifier.dart';

class ClothingClassifierRepository {
  final ClothingClassifier _service;
  ClothingClassifierRepository(this._service);

  Future<String> classify(Uint8List imageBytes, String mimeType) =>
      _service.classify(imageBytes, mimeType);
}
