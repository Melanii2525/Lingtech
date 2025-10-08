import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Level extends StatefulWidget {
  const Level({super.key});

  @override
  LevelState createState() => LevelState();
}

class LevelState extends State<Level> {
  final List<Map<String, dynamic>> sumberInfo = [
    {"text": "Baru memulai bahasa Inggris"},
    {"text": "Tahu beberapa kata yang umum digunakan"},
    {"text": "Bisa melakukan percakapan sederhana"},
    {"text": "Bisa berbicara tentang berbagai topik"},
    {"text": "Bisa membahas berbagai topik secara pribadi"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 22, right: 22),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    "assets/pensil.png",
                    width: 95,
                    height: 80,
                    fit: BoxFit.fill,
                  ),
                  const SizedBox(width: 8),
                  Container(
                    margin: const EdgeInsets.only(top: 24),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xB3FFC107),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Text(
                      "Berapa banyak bahasa Inggris\nyang kamu tahu?",
                      style: GoogleFonts.lexendDeca(
                        fontSize: 11,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: sumberInfo.length,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0x803F51B5),
                      border: Border.all(
                        color: const Color(0x803F51B5),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x40000000),
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      sumberInfo[index]['text'],
                      style: GoogleFonts.lexendDeca(
                        fontSize: 15,
                        color: const Color(0xFF000000),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFC107),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    // Navigate to the next screen
                    Navigator.pushNamed(context, '/tujuan');
                  },
                  child: Text(
                    "Selanjutnya",
                    style: GoogleFonts.lexendDeca(
                      fontSize: 20,
                      color: const Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
