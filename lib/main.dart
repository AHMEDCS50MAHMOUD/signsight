import 'package:flutter/material.dart';
import 'package:signsight/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SignSight',
      theme: ThemeData(
        primaryColor: const Color(0xFF2C2A4A),
        scaffoldBackgroundColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2C2A4A))
            .copyWith(surface: Colors.white),
      ),
      home: const HomePage(),
    );
  }
}
