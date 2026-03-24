import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yodha_fitness/providers/auth_provider.dart';
import 'package:yodha_fitness/providers/user_provider.dart';
import 'package:yodha_fitness/providers/workout_provider.dart';
import 'package:yodha_fitness/providers/nutrition_provider.dart';
import 'package:yodha_fitness/providers/progress_provider.dart';
import 'package:yodha_fitness/providers/step_provider.dart';
import 'package:yodha_fitness/utils/themes.dart';
import 'package:yodha_fitness/modules/authentication/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    if (kIsWeb || (Platform.isWindows)) {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: 'AIzaSyAnn_ANn0qpHtzl2kyy40NXo2tSomKHFCI',
          appId: '1:274382955530:web:mock_id', // Note: This might fail if strict validation is on. Using mock for now.
          messagingSenderId: '274382955530',
          projectId: 'gymsatishpesu',
          storageBucket: 'gymsatishpesu.firebasestorage.app',
        ),
      );
    } else {
      await Firebase.initializeApp();
    }
    debugPrint('YODHA FITNESS - Running with Firebase Auth');
  } catch (e) {
    debugPrint('❌ Firebase Initialization Failed: $e');
    // Proceed without Firebase (Auth will fail)
  }

  runApp(const YodhaFitnessApp());
}

class YodhaFitnessApp extends StatelessWidget {
  const YodhaFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => WorkoutProvider()),
        ChangeNotifierProvider(create: (_) => NutritionProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => StepProvider()),
      ],
      child: MaterialApp(
        title: 'YODHA FITNESS',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    try {
      debugPrint('🚀 Checking login status...');
      
      // Small delay for splash screen effect
      await Future.delayed(const Duration(seconds: 2));
      
      // Navigate to login screen
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    } catch (e) {
      debugPrint('❌ Error: $e');
      
      // Navigate to login on error
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).primaryColor,
              Theme.of(context).primaryColor.withOpacity(0.7),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.fitness_center,
                  size: 80,
                  color: Color(0xFFFF6B35),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'YODHA FITNESS',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Transform Your Body, Transform Your Life',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 48),
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
