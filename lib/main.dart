import 'package:flutter/material.dart';
import 'package:stardew_companion/screens/CommunityCenterScreen.dart';
import 'screens/CraftsRoomScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stardew Companion',
      home: const CommunityCenterScreen(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 103, 194, 80)),
      ),
      
    );
  }
}


