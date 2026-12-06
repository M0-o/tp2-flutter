import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Maximum raw image size kept in Firestore. Base64 adds ~33%, so this stays
/// comfortably below the 1 MiB document limit.
const int maxClothingImageBytes = 600 * 1024;

/// Resizes and re-encodes [bytes] as JPEG. Returns null when the image cannot
/// be decoded or is still too large after compression.
Uint8List? compressClothingImage(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;

  var image = img.bakeOrientation(decoded);
  if (image.width > 900 || image.height > 900) {
    image = img.copyResize(
      image,
      width: image.width >= image.height ? 900 : null,
      height: image.height > image.width ? 900 : null,
    );
  }

  var encoded = Uint8List.fromList(img.encodeJpg(image, quality: 70));
  if (encoded.length <= maxClothingImageBytes) return encoded;

  encoded = Uint8List.fromList(img.encodeJpg(image, quality: 50));
  if (encoded.length <= maxClothingImageBytes) return encoded;

  image = img.copyResize(
    image,
    width: image.width >= image.height ? 600 : null,
    height: image.height > image.width ? 600 : null,
  );
  encoded = Uint8List.fromList(img.encodeJpg(image, quality: 50));
  return encoded.length <= maxClothingImageBytes ? encoded : null;
}
