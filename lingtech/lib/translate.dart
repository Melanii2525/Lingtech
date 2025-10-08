import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingtech/pengaturan.dart';
import 'package:lingtech/profil.dart';
import 'package:lingtech/beranda.dart';
import 'package:translator/translator.dart';

class Translate extends StatefulWidget {
  const Translate({super.key});

  @override
  State<Translate> createState() => _TranslateState();
}

class _TranslateState extends State<Translate> {
  final TextEditingController inputController = TextEditingController();
  String sourceLang = 'id';
  String targetLang = 'en';
  String translatedText = '';
  int _selectedIndex = 1;

  final List<DropdownMenuItem<String>> languages = const [
    DropdownMenuItem(value: 'id', child: Text('Indonesia')),
    DropdownMenuItem(value: 'en', child: Text('Inggris')),
  ];

  Future<void> translateWithPlugin() async {
    final text = inputController.text.trim();
    if (text.isEmpty) {
      if (!mounted) return;
      setState(() {
        translatedText = 'Masukkan teks terlebih dahulu';
      });
      return;
    }

    try {
      final translator = GoogleTranslator();
      final translation =
          await translator.translate(text, from: sourceLang, to: targetLang);

      if (!mounted) return;
      setState(() {
        translatedText = translation.text;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        translatedText = 'Terjadi kesalahan saat menerjemahkan.';
      });
    }
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const Beranda()));
        break;
      case 1:
        break;
      case 2:
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const Pengaturan()));
        break;
      case 3:
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const Profil()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: Text('Terjemahan',
            style: GoogleFonts.lexendDeca(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/lensa.png', height: 80),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Terjemahan kilat, tanpa mantra dan sihir. Cukup ketik, dan biarkan Lingtech bekerja seperti ninja bahasa!',
                    style: GoogleFonts.lexendDeca(fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.amber.shade400,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: inputController,
                maxLines: 3,
                style: GoogleFonts.lexendDeca(),
                decoration: const InputDecoration.collapsed(
                  hintText: 'Masukkan teks ...',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField(
                    value: sourceLang,
                    items: languages,
                    decoration: const InputDecoration(
                      labelText: 'Dari',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      setState(() {
                        sourceLang = value!;
                        targetLang = (value == 'id') ? 'en' : 'id';
                        translatedText = '';
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField(
                    value: targetLang,
                    items: languages,
                    decoration: const InputDecoration(
                      labelText: 'Ke',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3F51B5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  translateWithPlugin();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 12.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.translate, color: Colors.white),
                      const SizedBox(width: 8),
                      Text('Terjemahkan',
                          style: GoogleFonts.lexendDeca(color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (translatedText.isNotEmpty)
              Card(
                color: Colors.white,
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    translatedText,
                    style: GoogleFonts.lexendDeca(fontSize: 18),
                  ),
                ),
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF3F51B5),
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _bottomNavItem(0, "assets/buku.png", "Beranda"),
            _bottomNavItem(1, "assets/terjemah.png", "Terjemahan"),
            _bottomNavItem(2, "assets/setting.png", "Setting"),
            _bottomNavItem(3, "assets/human.png", "Profil"),
          ],
        ),
      ),
    );
  }

  Widget _bottomNavItem(int index, String iconPath, String label) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(iconPath, width: 28),
          Text(
            label,
            style: GoogleFonts.lexendDeca(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}