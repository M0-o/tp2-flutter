import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tp2/data/repositories/cart_repository.dart';
import 'package:tp2/data/repositories/clothes_repository.dart';
import 'package:tp2/data/repositories/clothing_classifier_repository.dart';
import 'package:tp2/data/services/implementations/firestore_cart_service.dart';
import 'package:tp2/data/services/implementations/firestore_clothes_service.dart';
import 'package:tp2/data/services/implementations/gemini_clothing_classifier.dart';
import 'package:tp2/data/services/interfaces/cart_service.dart';
import 'package:tp2/data/services/interfaces/clothes_service.dart';
import 'package:tp2/data/services/interfaces/clothing_classifier.dart';

import 'data/repositories/user_repository.dart';
import 'data/services/implementations/firestore_user_service.dart';
import 'data/services/interfaces/user_service.dart';
import 'firebase_options.dart';
import 'ui/view_models/login_view_model.dart';
import 'ui/views/login_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  try {
    await FirebaseAppCheck.instance.activate(
      providerWeb: kDebugMode
          ? WebDebugProvider()
          : ReCaptchaV3Provider(
              const String.fromEnvironment('RECAPTCHA_SITE_KEY'),
            ),
    );
  } catch (e) {
    // Keep the rest of the app usable; AI calls will surface the error.
    debugPrint('App Check activation failed: $e');
  }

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
        Provider<ClothesService>(
          create: (ctx) =>
              FirestoreClothesService(ctx.read<FirebaseFirestore>()),
        ),
        Provider<ClothesRepository>(
          create: (ctx) => ClothesRepository(ctx.read<ClothesService>()),
        ),
        Provider<ClothingClassifier>(create: (_) => GeminiClothingClassifier()),
        Provider<ClothingClassifierRepository>(
          create: (ctx) =>
              ClothingClassifierRepository(ctx.read<ClothingClassifier>()),
        ),
        Provider<CartService>(
          create: (ctx) => FirestoreCartService(ctx.read<FirebaseFirestore>()),
        ),
        Provider<CartRepository>(
          create: (ctx) => CartRepository(ctx.read<CartService>()),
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
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      // Creates the viewmodel lazily and disposes it when the route is removed
      home: ChangeNotifierProvider(
        create: (ctx) => LoginViewModel(ctx.read<UserRepository>()),
        child: const LoginView(),
      ),
    );
  }
}
