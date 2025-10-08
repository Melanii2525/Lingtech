import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Alasan extends StatefulWidget {
  const Alasan({super.key});

  @override
  AlasanState createState() => AlasanState();
}

class AlasanState extends State<Alasan> {
  List<bool> checkboxValues = List.filled(7, false);

  final List<Map<String, dynamic>> sumberInfo = [
    {
      "label": "Untuk Kesenangan",
      "icon": "assets/hore.png"
    },
    {
      "label": "Mendukung Pendidikan",
      "icon": "assets/pendidikan.png"
    },
    {
      "label": "Berinteraksi",
      "icon": "assets/interaksi.png"
    },
    {
      "label": "Persiapan Jalan-Jalan",
      "icon": "assets/jalan.png"
    },
    {
      "label": "Memanfaatkan Waktu",
      "icon": "assets/waktu.png"
    },
    {
      "label": "Meningkatkan Karier",
      "icon": "assets/karir.png"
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
              padding: const EdgeInsets.only(left: 22, right: 22),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    "assets/tanya.png",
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
                      "Apa alasan utama kamu belajar\nbahasa Inggris?",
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
                      children: [
                        Image.asset(
                          sumberInfo[index]['icon'],
                          width: 25,
                          height: 25,
                          fit: BoxFit.fill,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            sumberInfo[index]['label'],
                            style: GoogleFonts.lexendDeca(
                              fontSize: 15,
                              color: const Color(0xFF000000),
                            ),
                          ),
                        ),
                        Checkbox(
                          value: checkboxValues[index],
                          onChanged: (bool? value) {
                            setState(() {
                              checkboxValues[index] = value!;
                            });
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          side: const BorderSide(color: Color(0xFF3F51B5)),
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
                    backgroundColor: checkboxValues.contains(true)
                        ? const Color(0xFFFFC107)
                        : Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: checkboxValues.contains(true)
                      ? () {
                          Navigator.pushNamed(context, '/level');
                        }
                      : null,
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
