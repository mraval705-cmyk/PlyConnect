import 'package:flutter/material.dart';
import 'guest/home.dart';
import 'guest/welcome.dart';
import 'resources/color_resources.dart';
import 'resources/sample_data.dart';
import 'services/auth_service.dart';
import 'services/firebase_service.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      await AuthService.restoreSession();
      await FirebaseService.seedInitialDataIfEmpty();
      await FirebaseService.syncAllFromFirestore();
    } catch (e) {
      debugPrint('Seed check error: $e');
    }

    if (!mounted) {
      return;
    }

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) {
        return;
      }

      final nextPage =
          (SampleData.isLoggedIn && SampleData.loggedInRole == 'customer')
              ? const GuestHomePage()
              : const WelcomePage();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => nextPage,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.background,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: 180,
                height: 180,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 24),
              const Text(
                'PlyConnect',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: ColorResources.primary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Quality plywood from trusted brands',
                style: TextStyle(
                  fontSize: 14,
                  color: ColorResources.text,
                ),
              ),
              const SizedBox(height: 48),
              const SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(
                  color: ColorResources.primary,
                  strokeWidth: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
