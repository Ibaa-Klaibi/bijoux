import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';


bool isLoggedIn = false;

void main() {
  runApp(const BijouxApp());
}

class BijouxApp extends StatelessWidget {
  const BijouxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bijoux',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        fontFamily: 'Ibarra Real Nova', 
      ),
      home: const SplashScreen(), 
    );
  }
}
  