import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasbih_counter/widgets/custom_painters.dart';
import 'dart:async';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/language');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFFFDC079), // Warm Orange
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background Mosque Silhouette
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: CustomPaint(
                size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height * 0.5),
                painter: MosquePainter(color: const Color.fromRGBO(0, 0, 0, 0.08)),
              ),
            ),
            
            // Top Icon (White Tasbih)
            Positioned(
              top: MediaQuery.of(context).padding.top + 50,
              child: CustomPaint(
                size: const Size(120, 160),
                painter: TasbihPainter(color: Colors.white),
              ),
            ),
            
            // Middle Text (Centered)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Text(
                  'Welcome to Tasbih\nCounter!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF1A1A1A),
                    letterSpacing: -1.0,
                    height: 1.1,
                  ),
                ),
              ),
            ),
            
            // Bottom Tasbih Icon (Faded)
            Positioned(
              bottom: 150,
              child: CustomPaint(
                size: const Size(80, 110),
                painter: TasbihPainter(color: const Color.fromRGBO(68, 68, 68, 0.5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
