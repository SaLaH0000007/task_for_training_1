import 'package:flutter/material.dart';
import 'package:task_for_training_1/main.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MyApp()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/logo.png",
              height: screenHeight(context) * 0.14,
              width: screenWidth(context) * 0.3,
            ),
            SizedBox(height: screenHeight(context) * 0.04),

            Text(
              "Modee",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: screenWidth(context) * 0.1,
                color: Color(0xFF005887),
                letterSpacing: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
