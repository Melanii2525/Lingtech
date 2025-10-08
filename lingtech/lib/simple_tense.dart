import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'latihan/latihan-simple.dart';

class SimpleTense extends StatefulWidget {
  const SimpleTense({super.key});

  @override
  State<SimpleTense> createState() => _SimpleTenseState();
}

class _SimpleTenseState extends State<SimpleTense> {
  List<Map<String, dynamic>> toBeList = [];
  final FlutterTts _flutterTts = FlutterTts();
  int? selectedIndex;
  double _latihanScale = 1.0;

  Future<void> loadToBeData() async {
    final String response = await rootBundle.loadString('assets/data/present_tense.json');
    final data = json.decode(response);

    setState(() {
      toBeList = List<Map<String, dynamic>>.from(data['present_tense']);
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
    loadToBeData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            // Header with Icon, Image & Title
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

            // List of present_tense data
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: toBeList.length,
                itemBuilder: (context, index) {
                  final item = toBeList[index];
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });

                      _speak(item['example']);

                      Future.delayed(const Duration(milliseconds: 400), () {
                        setState(() {
                          selectedIndex = null;
                        });
                      });
                    },
                    child: AnimatedScale(
                      scale: isSelected ? 1.05 : 1.0,
                      duration: const Duration(milliseconds: 300),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F4FF),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF3F51B5), width: 2),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Subject: ${item['subject']}",
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF3F51B5),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Verb: ${item['verb']}",
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF3F51B5),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['example'],
                              style: GoogleFonts.lexendDeca(fontSize: 16),
                            ),
                            Text(
                              item['translation'],
                              style: GoogleFonts.lexendDeca(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Button Latihan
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
                        MaterialPageRoute(builder: (context) => const LatihanSimple()),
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