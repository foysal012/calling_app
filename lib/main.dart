import 'package:calling_app/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'bottom_nav_bar/bottom_nav_bar_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calling App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      // home: const BottomNavBarScreen(),
      home: SplashScreen(),
    );
  }
}
