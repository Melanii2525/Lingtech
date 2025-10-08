import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingtech/screens/soal_screen.dart';
import 'package:lingtech/pengaturan.dart';
import 'package:lingtech/profil.dart';
import 'package:lingtech/translate.dart';

class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  _BerandaState createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> materiList1 = [
    {"title": "Huruf", "image": "assets/huruf.jpg", "active": true},
    {"title": "Angka", "image": "assets/angka.jpg", "active": true},
    {"title": "Hari & Bulan", "image": "assets/hari.jpg", "active": true},
    {"title": "Buah", "image": "assets/buah.jpeg", "active": true},
    {"title": "Hewan", "image": "assets/hewan.jpg", "active": true},
    {"title": "Warna", "image": "assets/warna.jpg", "active": true},
    {"title": "Keluarga", "image": "assets/keluarga.jpg", "active": true},
    {"title": "Benda", "image": "assets/benda.jpg", "active": true},
  ];

  final List<Map<String, dynamic>> materiList2 = [
    {"title": "To, Be", "image": "assets/to,be.jpeg", "active": true},
    {"title": "Aktivitas Harian", "image": "assets/aktivitas.jpeg", "active": true},
    {"title": "Bentuk Tunggal & Jamak", "image": "assets/tunggal&jamak.jpg", "active": true},
    {"title": "Simple Present Tense", "image": "assets/simple.jpeg", "active": true},
    {"title": "Ekspresi", "image": "assets/ekspresi.jpeg", "active": true},
  ];

  final List<Map<String, dynamic>> materiList3 = [
    {"title": "Tenses dasar", "image": "assets/tenses.jpeg", "active": true},
    {"title": "Percakapan sehari-hari", "image": "assets/percakapan.jpeg", "active": true},
    {"title": "Formal & Informal Expressions", "image": "assets/forvsinfor.jpg", "active": true},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        // Tetap di halaman ini (Beranda)
        break;
      case 1:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Translate()));
        break;
      case 2:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Pengaturan()));
        break;
      case 3:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Profil()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Image.asset("assets/yes.png", width: 40),
                          const Spacer(),
                          Image.asset("assets/inggris.png", width: 32),
                        ],
                      ),
                    ),
                    buildSection("BAGIAN 1\nDasar - Dasar Bahasa Inggris", materiList1, Colors.indigo),
                    buildSection("BAGIAN 2\nDasar Lanjut Bahasa Inggris", materiList2,Colors.amber,activeColor: Colors.amber,),
                    buildSection("BAGIAN 3\nPemahaman dan Percakapan", materiList3, Colors.indigo),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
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
          ),
        ],
      ),
    );
  }

  Widget buildSection(String title, List<Map<String, dynamic>> data, Color color, {Color activeColor = const Color(0xFF3F51B5)}) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.menu_book, color: Colors.white),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.lexendDeca(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(Icons.menu, color: Colors.white),
            ],
          ),
        ),
        Column(
          children: List.generate(data.length, (index) {
            final item = data[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: index % 2 == 0 ? 0 : 40,
                      right: index % 2 == 0 ? 40 : 0,
                    ),
                    child: materiItem(
                      item["title"],
                      item["image"],
                      isActive: item["active"],
                      activeColor: activeColor,
                      kategori: item["title"],
                      context: context,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget materiItem(String title, String imagePath,
      {bool isActive = false,
      Color activeColor = const Color(0xFF3F51B5),
      required String kategori,
      required BuildContext context}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SoalScreen(kategori: kategori)),
            );
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (isActive)
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: activeColor, width: 4),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: GoogleFonts.lexendDeca(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: isActive ? activeColor : Colors.black,
          ),
        ),
      ],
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
