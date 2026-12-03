import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/ui/view_models/cart_view_model.dart';
import 'package:tp2/ui/widgets/clothing_image.dart';


class DetailView extends StatelessWidget {
  final Clothing clothing;
  const DetailView({super.key, required this.clothing});

  Future<void> _onAdd(BuildContext context) async {
    // Grab what needs the context BEFORE the await
    final messenger = ScaffoldMessenger.of(context);
    final ok = await context.read<CartViewModel>().add(clothing);
    messenger.showSnackBar(
      SnackBar(content: Text(ok ? 'Ajouté au panier' : 'Erreur, réessayez')),
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: Text(value)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détail')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClothingImage(
              url: clothing.imageUrl,
              height: 300,
              width: double.infinity,
            ),
            const SizedBox(height: 16),
            Text(
              clothing.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            _row('Catégorie', clothing.category),
            _row('Taille', clothing.size),
            _row('Marque', clothing.brand),
            _row('Prix', '${clothing.price.toStringAsFixed(2)} €'),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Retour'),
                ),
                ElevatedButton(
                  onPressed: () => _onAdd(context),
                  child: const Text('Ajouter au panier'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
