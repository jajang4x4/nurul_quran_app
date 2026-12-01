import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NurulQuranApp());
}

class NurulQuranApp extends StatelessWidget {
  const NurulQuranApp({super.key});

  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nurul Quran',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}