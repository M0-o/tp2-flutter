import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/data/models/clothing.dart';
import 'package:tp2/ui/view_models/cart_view_model.dart';
import 'package:tp2/ui/view_models/clothes_view_models.dart';
import 'package:tp2/ui/views/detail_view.dart';
import 'package:tp2/ui/widgets/clothing_image.dart';



class BuyView extends StatelessWidget {
  const BuyView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ClothesViewModel>();

    if (vm.isLoading) return const Center(child: CircularProgressIndicator());
    if (vm.error != null) return Center(child: Text(vm.error!));

    // ListView.builder only builds visible rows, like FlatList in React Native
    return ListView.builder(
      itemCount: vm.clothes.length,
      itemBuilder: (context, i) {
        final c = vm.clothes[i];
        return ListTile(
          leading: ClothingImage(url: c.imageUrl, width: 56, height: 56),
          title: Text(c.title),
          subtitle: Text('Taille : ${c.size}'),
          trailing: Text('${c.price.toStringAsFixed(2)} €'),
          onTap: () => _openDetail(context, c),
        );
      },
    );
  }

  void _openDetail(BuildContext context, Clothing clothing) {
    final cart = context.read<CartViewModel>();
    Navigator.push(
      context,
      MaterialPageRoute(
        // .value re-exposes the EXISTING viewmodel to the new route
        builder: (_) => ChangeNotifierProvider.value(
          value: cart,
          child: DetailView(clothing: clothing),
        ),
      ),
    );
  }
}
