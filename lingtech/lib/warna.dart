import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'latihan/latihan-warna.dart';

class Warna extends StatefulWidget {
  const Warna({super.key});

  @override
  State<Warna> createState() => _WarnaState();
}

class _WarnaState extends State<Warna> {
  final List<Color> borderColors = [
    const Color(0xFF3F51B5),
    const Color(0xFFFFC107),
  ];

  final FlutterTts flutterTts = FlutterTts();
  List<Map<String, String>> warnaList = [];
  double _latihanScale = 1.0;
  int? _activeIndex;

  @override
  void initState() {
    super.initState();
    loadWarnaData();
  }

  Future<void> loadWarnaData() async {
    final String response =
        await rootBundle.loadString('assets/data/warna.json');
    final List<dynamic> data = json.decode(response);
    setState(() {
      warnaList = data.map((e) => Map<String, String>.from(e)).toList();
    });
  }

  Future<void> speakEnglish(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(text);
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
              child: warnaList.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: List.generate(warnaList.length, (index) {
                          final warna = warnaList[index];
                          final borderColor =
                              borderColors[index % borderColors.length];
                          final isActive = _activeIndex == index;

                          return GestureDetector(
                            onTap: () async {
                              setState(() {
                                _activeIndex = index;
                              });
                              await speakEnglish(warna['english'] ?? '');
                              await Future.delayed(
                                  const Duration(milliseconds: 500));
                              setState(() {
                                _activeIndex = null;
                              });
                            },
                            child: AnimatedScale(
                              scale: isActive ? 1.1 : 1.0, // Animasi memperbesar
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
                                      warna['image'] ?? '',
                                      width: 100, 
                                      height: 100,
                                      errorBuilder: (context, error, stackTrace) =>
                                          const Icon(Icons.image_not_supported),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      warna['english'] ?? '',
                                      style: GoogleFonts.lexendDeca(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: borderColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      warna['indonesia'] ?? '',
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
                        MaterialPageRoute(builder: (context) => const LatihanWarna()),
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