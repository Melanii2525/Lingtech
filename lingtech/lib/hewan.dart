import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'latihan/latihan-hewan.dart';

class Hewan extends StatefulWidget {
  const Hewan({super.key});

  @override
  State<Hewan> createState() => _HewanState();
}

class _HewanState extends State<Hewan> {
  final List<Color> borderColors = [
    const Color(0xFF3F51B5),
    const Color(0xFFFFC107),
  ];

  final FlutterTts flutterTts = FlutterTts();
  double _latihanScale = 1.0;
  List<Map<String, dynamic>> hewanList = [];
  int? selectedIndex;

  @override
  void initState() {
    super.initState();
    loadHewanData();
    initTTS();
  }

  Future<void> initTTS() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setPitch(1.0);
  }

  Future<void> speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  Future<void> loadHewanData() async {
    final String response = await rootBundle.loadString('assets/data/hewan.json');
    final data = json.decode(response);
    setState(() {
      hewanList = List<Map<String, dynamic>>.from(data);
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            // Header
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
                      "assets/yes.png",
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

            // Konten Hewan
            hewanList.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: List.generate(hewanList.length, (index) {
                          final hewan = hewanList[index];
                          final borderColor = borderColors[index % 2];
                          final isSelected = selectedIndex == index;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                              speak(hewan['english'] ?? '');
                              Future.delayed(const Duration(milliseconds: 300), () {
                                setState(() {
                                  selectedIndex = null;
                                });
                              });
                            },
                            child: AnimatedScale(
                              scale: isSelected ? 1.05 : 1.0,
                              duration: const Duration(milliseconds: 300),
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
                                      hewan['image'] ?? '',
                                      width: 60,
                                      height: 60,
                                      errorBuilder: (context, error, stackTrace) =>
                                          const Icon(Icons.image_not_supported),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      hewan['english'] ?? '',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: borderColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      hewan['indonesia'] ?? '',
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

            // Tombol Latihan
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
                        MaterialPageRoute(builder: (context) => const LatihanHewan()),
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