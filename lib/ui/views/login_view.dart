import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../view_models/login_view_model.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // The controllers are UI state, so they stay in the view
  final _loginCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  Future<void> _onLogin() async {
    final login = _loginCtrl.text.trim();
    final ok = await context
        .read<LoginViewModel>() // one-time lookup inside a callback
        .login(login, _passwordCtrl.text);
    if (!mounted) return;
    if (ok) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeView(login: login)),
      );
    }
  }

  @override
  void dispose() {
    _loginCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose(); // the viewmodel is disposed by ChangeNotifierProvider
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LoginViewModel>(); // rebuilds on notifyListeners

    return Scaffold(
      appBar: AppBar(
        title: const Text('MIAGED'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _loginCtrl,
              decoration: const InputDecoration(labelText: 'Login'),
            ),
            TextField(
              controller: _passwordCtrl,
              obscureText: true, // AC#3
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 16),
            if (vm.error != null)
              Text(vm.error!, style: const TextStyle(color: Colors.red)),
            ElevatedButton(
              onPressed: vm.isLoading ? null : _onLogin,
              child: vm.isLoading
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Se connecter'),
            ),
          ],
        ),
      ),
    );
  }
}

// Temporary stub, replaced in step 2
class HomeView extends StatelessWidget {
  final String login;
  const HomeView({super.key, required this.login});

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('Connecté : $login')));
}
