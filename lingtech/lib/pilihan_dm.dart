import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Pilihan_dm extends StatefulWidget {
  const Pilihan_dm({super.key});

  @override
  Pilihan_dmState createState() => Pilihan_dmState();
}

class Pilihan_dmState extends State<Pilihan_dm> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Container(
          color: const Color(0xFFFFFFFF),
          width: double.infinity,
          child: Column(
            children: [
              const SizedBox(height: 32),
              // Bagian atas seperti bubble chat
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/yes.png",
                      width: screenWidth * 0.35,
                      height: screenWidth * 0.25,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(top: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xB3FFC107),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                        ),
                        child: Text(
                          "Kamu pengguna baru\natau lama nih?\nLogin atau daftar\ndulu, yuk!",
                          style: GoogleFonts.lexendDeca(
                            color: const Color(0xFF000000),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Tombol di bawah
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFAFAFA),
                        side: const BorderSide(color: Color(0xFF3F51B5), width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/masuk');
                      },
                      child: Text(
                        "Masuk",
                        style: GoogleFonts.lexendDeca(
                          color: const Color(0xFFFFC107),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFC107),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/daftar');
                      },
                      child: Text(
                        "Daftar",
                        style: GoogleFonts.lexendDeca(
                          color: const Color(0xFFFAFAFA),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}