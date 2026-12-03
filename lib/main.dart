import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'data/repositories/user_repository.dart';
import 'data/services/firestore_user_service.dart';
import 'data/services/user_service.dart';
import 'firebase_options.dart';
import 'ui/view_models/login_view_model.dart';
import 'ui/views/login_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        // Order matters: each provider can read the ones above it
        Provider<FirebaseFirestore>(create: (_) => FirebaseFirestore.instance),
        Provider<UserService>(
          create: (ctx) => FirestoreUserService(ctx.read<FirebaseFirestore>()),
        ),
        Provider<UserRepository>(
          create: (ctx) => UserRepository(ctx.read<UserService>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MIAGED',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // Creates the viewmodel lazily and disposes it when the route is removed
      home: ChangeNotifierProvider(
        create: (ctx) => LoginViewModel(ctx.read<UserRepository>()),
        child: const LoginView(),
      ),
    );
  }
}
