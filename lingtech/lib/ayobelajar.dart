import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Ayobelajar extends StatefulWidget {
  const Ayobelajar({super.key});

  @override
  AyobelajarState createState() => AyobelajarState();
}

class AyobelajarState extends State<Ayobelajar> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, '/beranda');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: const Color(0xFFFFFFFF),
          width: double.infinity,
          height: double.infinity,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 232,
                    height: 177,
                    child: Image.asset(
                      "assets/oke.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    "Ayo mulai belajar bahasa Inggris bersama Lingtech!!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lexendDeca(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF3F51B5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}