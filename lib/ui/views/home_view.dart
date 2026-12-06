import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/data/repositories/cart_repository.dart';
import 'package:tp2/data/repositories/clothes_repository.dart';
import 'package:tp2/data/repositories/user_repository.dart';
import 'package:tp2/ui/view_models/cart_view_model.dart';
import 'package:tp2/ui/view_models/clothes_view_models.dart';
import 'package:tp2/ui/view_models/profile_view_model.dart';
import 'package:tp2/ui/views/cart_view.dart';
import 'package:tp2/ui/views/profile_view.dart';


import 'buy_view.dart';

class HomeView extends StatefulWidget {
  final String login;
  const HomeView({super.key, required this.login});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0;
  static const _titles = ['Acheter', 'Panier', 'Profil'];

  @override
  Widget build(BuildContext context) {
    // Created once, disposed when HomeView leaves the tree (logout = clean state)
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (ctx) =>
              ClothesViewModel(ctx.read<ClothesRepository>())..load(),
        ),
        ChangeNotifierProvider(
          create: (ctx) =>
              CartViewModel(ctx.read<CartRepository>(), widget.login)..load(),
        ),
        ChangeNotifierProvider(
          create: (ctx) =>
              ProfileViewModel(ctx.read<UserRepository>(), widget.login)
                ..load(),
        ),
      ],
      child: Scaffold(
        appBar: _index == 2 ? null : AppBar(title: Text(_titles[_index])),
        // IndexedStack keeps every tab alive, so switching doesn't reload
        body: IndexedStack(
          index: _index,
          children: const [
            BuyView(),
            CartView(),
            ProfileView()
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          selectedItemColor: Colors.orange, // AC#2: selected tab differs
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.attach_money),
              label: 'Acheter',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_basket),
              label: 'Panier',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
