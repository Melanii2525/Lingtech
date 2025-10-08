import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'latihan/latihan-tunggal.dart';

class TunggalJamak extends StatefulWidget {
  const TunggalJamak({super.key});

  @override
  State<TunggalJamak> createState() => _TunggalJamakState();
}

class _TunggalJamakState extends State<TunggalJamak> {
  final FlutterTts _flutterTts = FlutterTts();
  List<Map<String, dynamic>> dataList = [];
  int? selectedIndex;
  double _latihanScale = 1.0;

  Future<void> loadData() async {
    final String response = await rootBundle.loadString('assets/data/jamak_tunggal.json');
    final data = json.decode(response);

    final List<dynamic> singularList = data['singular'];
    final List<dynamic> pluralList = data['plural'];

    setState(() {
      dataList = List.generate(singularList.length, (index) {
        return {
          'tunggal': singularList[index]['word'],
          'jamak': pluralList[index]['word'],
          'example': pluralList[index]['example'],
          'translation': pluralList[index]['translation'],
        };
      });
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
    loadData();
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
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Tunggal → Jamak',
                  style: GoogleFonts.lexendDeca(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF3F51B5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: dataList.length,
                itemBuilder: (context, index) {
                  final item = dataList[index];
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });

                      _speak(item['jamak']);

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
                              "${item['tunggal']} → ${item['jamak']}",
                              style: GoogleFonts.lexendDeca(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF3F51B5),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Contoh: ${item['example'] ?? '-'}",
                              style: GoogleFonts.lexendDeca(fontSize: 16),
                            ),
                            if (item['translation'] != null)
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
                        MaterialPageRoute(builder: (context) => const LatihanTunggal()),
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