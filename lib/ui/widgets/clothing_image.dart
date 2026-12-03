import 'package:material_ui/material_ui.dart';

class ClothingImage extends StatelessWidget {
  final String url;
  final double? width, height;
  const ClothingImage({super.key, required this.url, this.width, this.height});

  @override
  Widget build(BuildContext context) => Image.network(
    url,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stack) => SizedBox(
      width: width,
      height: height,
      child: const Icon(Icons.broken_image),
    ),
  );
}
