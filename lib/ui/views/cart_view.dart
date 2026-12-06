import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/ui/view_models/cart_view_model.dart';
import 'package:tp2/ui/widgets/clothing_image.dart';



class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CartViewModel>();

    if (vm.isLoading) return const Center(child: CircularProgressIndicator());
    if (vm.error != null) return Center(child: Text(vm.error!));

    return Column(
      children: [
        Expanded(
          child: vm.items.isEmpty
              ? const Center(child: Text('Votre panier est vide'))
              : ListView.builder(
                  itemCount: vm.items.length,
                  itemBuilder: (context, i) {
                    final c = vm.items[i];
                    return ListTile(
                      leading: ClothingImage(
                        url: c.imageUrl,
                        width: 56,
                        height: 56,
                      ),
                      title: Text(c.title),
                      subtitle: Text('Taille : ${c.size}'),
                      // Price + cross on the right (AC#3)
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('${c.price.toStringAsFixed(2)} €'),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () =>
                                context.read<CartViewModel>().remove(c),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
        // Grand total, no other action button (AC#2, AC#4)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.teal.shade50,
          child: Text(
            'Total : ${vm.total.toStringAsFixed(2)} €',
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ],
    );
  }
}
