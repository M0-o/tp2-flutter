import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/data/repositories/clothes_repository.dart';
import 'package:tp2/data/repositories/clothing_classifier_repository.dart';
import 'package:tp2/data/utils/image_compressor.dart';
import 'package:tp2/ui/view_models/add_clothing_view_model.dart';

class AddClothingView extends StatelessWidget {
  const AddClothingView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => AddClothingViewModel(
        ctx.read<ClothesRepository>(),
        ctx.read<ClothingClassifierRepository>(),
      ),
      child: const _AddClothingForm(),
    );
  }
}

class _AddClothingForm extends StatefulWidget {
  const _AddClothingForm();

  @override
  State<_AddClothingForm> createState() => _AddClothingFormState();
}

class _AddClothingFormState extends State<_AddClothingForm> {
  final _category = TextEditingController();
  final _title = TextEditingController();
  final _size = TextEditingController();
  final _brand = TextEditingController();
  final _price = TextEditingController();

  Uint8List? _imageBytes;
  bool _isPicking = false;

  Future<void> _pickImage() async {
    final messenger = ScaffoldMessenger.of(context);
    final vm = context.read<AddClothingViewModel>();
    setState(() => _isPicking = true);
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 70,
      );
      if (picked == null) return;

      final compressed = compressClothingImage(await picked.readAsBytes());
      if (compressed == null) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Image trop lourde ou illisible')),
        );
        return;
      }
      if (!mounted) return;
      setState(() {
        _imageBytes = compressed;
        _category.clear();
      });

      final category = await vm.classify(compressed, 'image/jpeg');
      if (!mounted) return;
      if (category != null) {
        setState(() => _category.text = category);
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text(vm.error ?? 'Erreur, réessayez')),
        );
      }
    } catch (e) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Impossible de lire l\'image')),
      );
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
  }

  Future<void> _onSave() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final vm = context.read<AddClothingViewModel>();

    if (_imageBytes == null || _category.text.isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Choisissez une image à classer')),
      );
      return;
    }
    if (_title.text.trim().isEmpty ||
        _size.text.trim().isEmpty ||
        _brand.text.trim().isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Remplissez tous les champs')),
      );
      return;
    }
    final price = double.tryParse(_price.text);
    if (price == null || price <= 0) {
      messenger.showSnackBar(const SnackBar(content: Text('Prix invalide')));
      return;
    }

    final saved = await vm.save(
      imageBytes: _imageBytes!,
      mimeType: 'image/jpeg',
      title: _title.text.trim(),
      category: _category.text,
      size: _size.text.trim(),
      brand: _brand.text.trim(),
      price: price,
    );
    if (!mounted) return;
    if (saved != null) {
      messenger.showSnackBar(const SnackBar(content: Text('Vêtement ajouté')));
      navigator.pop(true);
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(vm.error ?? 'Erreur, réessayez')),
      );
    }
  }

  @override
  void dispose() {
    for (final c in [_category, _title, _size, _brand, _price]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AddClothingViewModel>();
    final busy = _isPicking || vm.isClassifying || vm.isSaving;
    final canSave = _imageBytes != null && _category.text.isNotEmpty && !busy;

    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un vêtement')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_imageBytes != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(
                _imageBytes!,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
          ],
          ElevatedButton.icon(
            onPressed: busy ? null : _pickImage,
            icon: const Icon(Icons.photo_library),
            label: Text(
              _imageBytes == null ? 'Choisir une image' : 'Changer l\'image',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _category,
            readOnly: true,
            decoration: InputDecoration(
              labelText: 'Catégorie (détectée automatiquement)',
              suffixIcon: vm.isClassifying
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : null,
            ),
          ),
          if (vm.error != null) ...[
            const SizedBox(height: 6),
            Text(vm.error!, style: const TextStyle(color: Colors.red)),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'Titre'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _size,
            decoration: const InputDecoration(labelText: 'Taille'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _brand,
            decoration: const InputDecoration(labelText: 'Marque'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _price,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(labelText: 'Prix (€)'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: canSave ? _onSave : null,
            child: vm.isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Valider'),
          ),
        ],
      ),
    );
  }
}
