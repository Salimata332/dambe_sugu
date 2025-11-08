import 'package:flutter/material.dart';
import 'dart:async';

// Page d'accueil initiale (splash)
class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Simuler chargement puis rediriger vers /home
    Timer(const Duration(seconds: 1), () => Navigator.of(context).pushReplacementNamed('/home'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF3E7),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: const [
          Icon(Icons.storefront, size: 64, color: Color(0xFFE67E22)),
          SizedBox(height: 16),
          Text('Dambe Sugu', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}
