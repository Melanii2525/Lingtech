import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'latihan/latihan-buah.dart';

class Buah extends StatefulWidget {
  const Buah({super.key});

  @override
  State<Buah> createState() => _BuahState();
}

class _BuahState extends State<Buah> {
  final List<Color> borderColors = [
    const Color(0xFF3F51B5),
    const Color(0xFFFFC107),
  ];

  double _latihanScale = 1.0;
  List<Map<String, dynamic>> buahList = [];
  int? selectedIndex;

  final FlutterTts _flutterTts = FlutterTts();

  Future<void> loadFruitData() async {
    final String response =
        await rootBundle.loadString('assets/data/buah.json');
    final data = json.decode(response);
    setState(() {
      buahList = List<Map<String, dynamic>>.from(data).map((buah) {
        buah['scale'] = 1.0; // Menambahkan properti skala pada setiap buah
        return buah;
      }).toList();
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  @override
  void initState() {
    super.initState();
    loadFruitData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);  // This will navigate back to the previous screen
                  },
                  child: const Icon(
                    Icons.arrow_back,
                    size: 40,
                    color: Color(0xB3FFC107), // Yellowish color
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "assets/tablet.png",
                      width: 50,
                      height: 50,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Lingtech',
                      style: GoogleFonts.lexendDeca(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3F51B5),
                      ),
                    ),
                  ],
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(buahList.length, (index) {
                    final borderColor = borderColors[index % 2];
                    final buah = buahList[index];

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index; // Menandai item yang dipilih
                        });

                        _speak(buah['english'] ?? '');

                        // Reset setelah animasi selesai
                        Future.delayed(const Duration(milliseconds: 300), () {
                          setState(() {
                            selectedIndex = null;
                          });
                        });
                      },
                      child: AnimatedScale(
                        scale: selectedIndex == index ? 1.05 : 1.0, // Menggunakan skala jika dipilih
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: Container(
                          width: MediaQuery.of(context).size.width / 2 - 26,
                          height: 200,
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor, width: 3),
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xFFFAFAFA),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.network(
                                buah['image'] ?? '',
                                width: 60,
                                height: 60,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.image_not_supported),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                buah['english'] ?? '',
                                style: GoogleFonts.lexendDeca(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: borderColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                buah['indonesia'] ?? '',
                                style: GoogleFonts.lexendDeca(
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: AnimatedScale(
                scale: _latihanScale,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _latihanScale = 1.1;
                    });

                    Future.delayed(const Duration(milliseconds: 100), () {
                      setState(() {
                        _latihanScale = 1.0;
                      });
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LatihanBuah()),
                      );
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    backgroundColor: const Color(0xFF3F51B5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side: const BorderSide(color: Color(0xFFFFC107), width: 2),
                    ),
                  ),
                  child: Text(
                    'Latihan',
                    style: GoogleFonts.lexendDeca(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}