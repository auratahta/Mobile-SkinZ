import 'package:flutter/material.dart';
import 'screen/splash_screen.dart';

void main() {
  runApp(const SkinZApp());
  WidgetsFlutterBinding.ensureInitialized();
}

class SkinZApp extends StatelessWidget {
  const SkinZApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkinZ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Aclonica',
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'Aclonica',
            color: Color(0xFFD47EA6),
          ),
          bodyLarge: TextStyle(fontFamily: 'Nobile'),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
