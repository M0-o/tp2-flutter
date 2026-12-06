import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/data/repositories/user_repository.dart';
import 'package:tp2/ui/view_models/login_view_model.dart';

import 'login_view.dart';

/// Wires LoginView to its ViewModel. Used at startup and after logout.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (ctx) => LoginViewModel(ctx.read<UserRepository>()),
    child: const LoginView(),
  );
}
