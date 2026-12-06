import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:tp2/data/models/clothing_category.dart';
import 'package:tp2/data/utils/image_compressor.dart';

void main() {
  group('normalizeCategory', () {
    test('keeps an allowed category', () {
      expect(normalizeCategory('Pantalon'), 'Pantalon');
    });

    test('is case-insensitive and trims', () {
      expect(normalizeCategory('  robe '), 'Robe');
    });

    test('falls back to Autre when unknown', () {
      expect(normalizeCategory('Chapeau'), 'Autre');
    });
  });

  group('compressClothingImage', () {
    test('resizes and keeps the image under the limit', () {
      final source = img.Image(width: 1200, height: 1200);
      img.fill(source, color: img.ColorRgb8(200, 100, 50));
      final bytes = Uint8List.fromList(img.encodePng(source));

      final compressed = compressClothingImage(bytes);

      expect(compressed, isNotNull);
      expect(compressed!.length, lessThanOrEqualTo(maxClothingImageBytes));
    });

    test('returns null for invalid bytes', () {
      expect(compressClothingImage(Uint8List.fromList([1, 2, 3])), isNull);
    });
  });
}
