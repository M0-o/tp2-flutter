import 'package:flutter/services.dart'; // FilteringTextInputFormatter
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/ui/views/login_screen.dart';

import '../../data/models/app_user.dart';
import '../view_models/clothes_view_models.dart';
import '../view_models/profile_view_model.dart';
import 'add_clothing_view.dart';

/// Gate: shows a spinner or an error until the user is loaded.
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();
    final user = vm.user;
    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Mon profil')),
        body: Center(
          child: vm.error != null
              ? Text(vm.error!)
              : const CircularProgressIndicator(),
        ),
      );
    }
    return _ProfileForm(user: user);
  }
}

class _ProfileForm extends StatefulWidget {
  final AppUser user;
  const _ProfileForm({required this.user});

  @override
  State<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<_ProfileForm> {
  // Controllers are filled once from the loaded user, then own the edits
  late final _login = TextEditingController(text: widget.user.login);
  late final _password = TextEditingController(text: widget.user.password);
  late final _birthday = TextEditingController(text: widget.user.birthday);
  late final _address = TextEditingController(text: widget.user.address);
  late final _postalCode = TextEditingController(text: widget.user.postalCode);
  late final _city = TextEditingController(text: widget.user.city);

  Future<void> _onSave() async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await context.read<ProfileViewModel>().save(
      AppUser(
        login: widget.user.login,
        password: _password.text,
        birthday: _birthday.text.trim(),
        address: _address.text.trim(),
        postalCode: _postalCode.text.trim(),
        city: _city.text.trim(),
      ),
    );
    messenger.showSnackBar(
      SnackBar(content: Text(ok ? 'Profil enregistré' : 'Erreur, réessayez')),
    );
  }

  Future<void> _onAddClothing() async {
    final clothesVm = context.read<ClothesViewModel>();
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const AddClothingView()),
    );
    if (!mounted) return;
    if (saved == true) {
      await clothesVm.load();
    }
  }

  void _onLogout() {
    // Removes every route, so HomeView and its viewmodels are disposed
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    for (final c in [
      _login,
      _password,
      _birthday,
      _address,
      _postalCode,
      _city,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    bool obscure = false,
    bool readOnly = false,
    TextInputType? keyboard,
    List<TextInputFormatter>? formatters,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: controller,
      obscureText: obscure,
      readOnly: readOnly,
      keyboardType: keyboard,
      inputFormatters: formatters,
      decoration: InputDecoration(labelText: label),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon profil'),
        actions: [
          TextButton(
            onPressed: _onSave,
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            child: const Text('Valider'),
          ),
        ],
      ),
      // ListView so the keyboard never causes an overflow
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _field('Login', _login, readOnly: true),
          _field('Password', _password, obscure: true),
          _field('Anniversaire', _birthday),
          _field('Adresse', _address),
          _field(
            'Code Postal',
            _postalCode,
            keyboard: TextInputType.number,
            formatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          _field('Ville', _city),
          const SizedBox(height: 8),
          Center(
            child: ElevatedButton.icon(
              onPressed: _onAddClothing,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un vêtement'),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: ElevatedButton(
              onPressed: _onLogout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Se déconnecter'),
            ),
          ),
        ],
      ),
    );
  }
}
