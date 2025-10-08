import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'latihan/latihan-forvsinfor.dart';

class Forvsinfor extends StatefulWidget {
  const Forvsinfor({super.key});

  @override
  State<Forvsinfor> createState() => _ForvsinforState();
}

class _ForvsinforState extends State<Forvsinfor> {
  List<Map<String, dynamic>> expressionsList = [];
  String? explanation;  
  final FlutterTts _flutterTts = FlutterTts();
  int? selectedIndex;
  double _latihanScale = 1.0;

  Future<void> loadExpressionsData() async {
    final String response = await rootBundle.loadString('assets/data/formalvsinformal.json');
    final data = json.decode(response);

    setState(() {
      expressionsList = List<Map<String, dynamic>>.from(data['expressions']);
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
    loadExpressionsData();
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

            // List of Expressions (Materi)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: expressionsList.length,
                itemBuilder: (context, index) {
                  final item = expressionsList[index];
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });

                      _speak(item['formal'] + ' / ' + item['informal']);  // Speak both formal and informal expressions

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
                              'Context: ${item['context']}',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF3F51B5),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Formal: ${item['formal']}',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Informal: ${item['informal']}',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16,
                                color: Colors.black,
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
                        MaterialPageRoute(builder: (context) => const LatihanForvsinfor()),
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