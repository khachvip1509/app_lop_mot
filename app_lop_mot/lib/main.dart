import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const KidLearningApp());
}

class KidLearningApp extends StatelessWidget {
  const KidLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bé Học Lớp 1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}