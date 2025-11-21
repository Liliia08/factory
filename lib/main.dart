import 'package:flutter/material.dart';
import 'package:wordfactory2/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WordsFactory',
      home: const SplashScreen(),
    );
  }
}

