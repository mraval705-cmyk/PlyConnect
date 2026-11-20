import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'resources/theme_resources.dart';
import 'splash.dart';

/// Entry point of the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init: $e');
  }
  runApp(const PlyConnectApp());
}

class PlyConnectApp extends StatelessWidget {
  const PlyConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PlyConnect',
      theme: ThemeResources.light,
      home: const SplashPage(),
    );
  }
}
