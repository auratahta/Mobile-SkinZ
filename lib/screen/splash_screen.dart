import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8C8E0), // Pink at top
              Color(0xFFD9C8F1), // Purple at bottom
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 2),
              // Face mask image - centered and properly sized
              Container(
                height: 300,
                width: 300,
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/skinz.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 30),
              // SkinZ text
              const Text(
                'SkinZ',
                style: TextStyle(
                  fontFamily: 'Aclonica',
                  fontSize: 48,
                  color: Color(0xFFE69DB8),
                ),
              ),
              const Spacer(flex: 3),
              // My Schedule button
              Padding(
                padding: const EdgeInsets.only(bottom: 100.0),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    color: Colors.white,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: () {
                        // Navigate to login screen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Center(
                        child: Text(
                          'My Schedule',
                          style: TextStyle(
                            fontFamily: 'Nobile',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFE69DB8),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
