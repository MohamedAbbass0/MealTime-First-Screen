import 'package:flutter/material.dart';
import 'method/button_customize.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFAF6),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            // App Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2E5E3E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Image.asset(
                'assets/images/Logo.jpg',
                width: 48,
                height: 48,
              ),
            ),
            const SizedBox(height: 20),
            const Spacer(),
            // Get Started Button (from separate file)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: customButton(
                text: "Get Started",
                onPressed: () {
                  // Navigate to next page
                },
              ),
            ),
            const SizedBox(height: 12),
            // Login Text
            GestureDetector(
              onTap: () {
                // Navigate to login
              },
              child: const Text(
                "Already a member? Login",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
