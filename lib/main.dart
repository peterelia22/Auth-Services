import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_test/core/srevices/supbase_auth_service.dart';
import 'package:firebase_test/features/auth/presentation/views/signup_view.dart';
import 'package:firebase_test/features/home/presentation/views/home_view.dart';
import 'package:flutter/material.dart';

import 'core/srevices/get_it_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await SupabaseAuthService.initSupabase();
    log('Supabase initialized');
  } on Exception catch (e) {
    log('Error initializing Supabase: $e');
  }

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    log('Firebase initialized');
  } on Exception catch (e) {
    log('Error initializing Firebase: $e');
  }
  setupGetit();

  runApp(AuthApp());
}

class AuthApp extends StatelessWidget {
  const AuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeView());
  }
}
