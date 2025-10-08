import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Tujuan extends StatefulWidget {
  const Tujuan({super.key});

  @override
  TujuanState createState() => TujuanState();
}

class TujuanState extends State<Tujuan> {
  final List<Map<String, dynamic>> sumberInfo = [
    {
      "label": "Berbicara dengan percaya diri",
      "desc": "Meningkatkan kemampuan berbicara\nbahasa Inggris dengan lancar dan\ntanpa rasa ragu dalam berbagai situasi.",
      "icon": "assets/chat.png"
    },
    {
      "label": "Mengembangkan kosakata",
      "desc": "Memperluas kata dalam bahasa Inggris agar\nlebih mudah memahami dan menyampaikan\nberbagai topik.",
      "icon": "assets/kosakata.png"
    },
    {
      "label": "Meningkatkan kemampuan mendengar",
      "desc": "Melatih telinga agar lebih peka dalam\nmemahami percakapan bahasa Inggris, baik\ndari native speaker maupun media.",
      "icon": "assets/mendengar.png"
    },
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
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    "assets/silahkan.png",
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
                      "Tujuan apa yang ingin kamu\nraih dengan belajar\nbahasa Inggris?",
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
                        horizontal: 14, vertical: 10),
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
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          sumberInfo[index]['icon'],
                          width: 40,
                          height: 40,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sumberInfo[index]['label'],
                                style: GoogleFonts.lexendDeca(
                                  fontSize: 15,
                                  color: const Color(0xFF000000),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (sumberInfo[index]['desc'] != null)
                                Text(
                                  sumberInfo[index]['desc'],
                                  style: GoogleFonts.lexendDeca(
                                    fontSize: 12,
                                    color: const Color(0xFF000000),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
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
                    // Aksi ketika tombol ditekan
                    Navigator.pushNamed(context, '/pilihan_dm');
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