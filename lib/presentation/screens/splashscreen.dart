import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dart:async';
import 'package:mixer_coderoof/presentation/screens/homescreen.dart';

class MixerSplashScreen extends StatefulWidget {
  const MixerSplashScreen({super.key});

  @override
  State<MixerSplashScreen> createState() => _MixerSplashScreenState();
}

class _MixerSplashScreenState extends State<MixerSplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MixerHomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Mixer',
          style: GoogleFonts.onest(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xFF22242B),
          ),
        ),
      ),
    );
  }
}
