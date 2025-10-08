import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'latihan/latihan-huruf.dart';

class Huruf extends StatefulWidget {
  const Huruf({super.key});

  @override
  State<Huruf> createState() => _HurufState();
}

class _HurufState extends State<Huruf> {
  final FlutterTts _flutterTts = FlutterTts();
  final List<String> hurufList = List.generate(26, (index) => String.fromCharCode(65 + index));
  final List<Color> borderColors = [
    const Color(0xFF3F51B5),
    const Color(0xFFFFC107),
  ];

  int? selectedIndex;
  double _buttonScale = 1.0;
  double _latihanScale = 1.0;

  void _speakHuruf(String huruf) async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setPitch(1);
    await _flutterTts.speak(huruf);
  }

  void _onLatihanPressed() {
    setState(() {
      _buttonScale = 0.95;
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _buttonScale = 1.0;
      });
    });
  }

  void _onBoxPressed(int index) {
    setState(() {
      selectedIndex = index;
    });

    _speakHuruf(hurufList[index]);

    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        selectedIndex = null;
      });
    });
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
                    Navigator.pop(context);  
                  },
                  child: const Icon(
                    Icons.arrow_back,
                    size: 40,
                    color: Color(0xB3FFC107), 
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
                  children: List.generate(hurufList.length, (index) {
                    final huruf = hurufList[index];
                    final borderColor = borderColors[index % 2];

                    return GestureDetector(
                      onTap: () => _onBoxPressed(index),
                      child: AnimatedScale(
                        scale: selectedIndex == index ? 1.1 : 1.0,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: Container(
                          width: MediaQuery.of(context).size.width / 2 - 26,
                          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor, width: 3),
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xFFFAFAFA),
                          ),
                          child: Center(
                            child: Text(
                              huruf,
                              style: GoogleFonts.lexendDeca(
                                fontSize: 90,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                              ),
                            ),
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
                        MaterialPageRoute(builder: (context) => const LatihanHuruf()),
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