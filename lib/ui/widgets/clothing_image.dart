import 'dart:convert';

import 'package:material_ui/material_ui.dart';

class ClothingImage extends StatelessWidget {
  final String url;
  final double? width, height;
  const ClothingImage({super.key, required this.url, this.width, this.height});

  Widget _broken() => SizedBox(
    width: width,
    height: height,
    child: const Icon(Icons.broken_image),
  );

  @override
  Widget build(BuildContext context) {
    if (url.startsWith('data:image')) {
      final comma = url.indexOf(',');
      if (comma != -1) {
        try {
          final bytes = base64Decode(url.substring(comma + 1));
          return Image.memory(
            bytes,
            width: width,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => _broken(),
          );
        } catch (_) {
          return _broken();
        }
      }
    }

    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => _broken(),
    );
  }
}
