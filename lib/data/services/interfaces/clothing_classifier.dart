import 'dart:typed_data';

abstract class ClothingClassifier {
  Future<String> classify(Uint8List imageBytes, String mimeType);
}
