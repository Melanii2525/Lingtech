import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  WelcomeState createState() => WelcomeState();
}

class WelcomeState extends State<Welcome> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, '/animasi1');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFFFFFFF),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Tengah secara vertikal
                crossAxisAlignment: CrossAxisAlignment.center, // Tengah secara horizontal
                children: [
                  // Gambar logo
                  Container(
                    margin: const EdgeInsets.only(bottom: 40),
                    width: 205,
                    height: 157,
                    child: Image.asset(
                      "assets/yes.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                  // Judul "Selamat Datang!"
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: Text(
                      "Selamat Datang!",
                      style: GoogleFonts.lexendDeca(
                        color: const Color(0xFF3F51B5),
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // Deskripsi aplikasi
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 38),
                    child: Text(
                      "Buka dunia baru lewat kata-kata.\nBelajar bahasa Inggris jadi lebih seru, mudah, dan menyenangkan!",
                      style: GoogleFonts.lexendDeca(
                        color: const Color(0xFF1C1C1C),
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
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