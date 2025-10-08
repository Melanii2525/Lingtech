import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingtech/auth/auth_service.dart';
import 'package:lingtech/bantuan.dart';
import 'package:lingtech/kebijakanprivasi.dart';
import 'package:lingtech/ketentuanpengguna.dart';
import 'package:lingtech/saran.dart';
import 'package:lingtech/translate.dart';
import 'package:lingtech/beranda.dart';
import 'package:lingtech/profil.dart';
import 'package:lingtech/splashscreen.dart';
import 'package:lingtech/editprofile.dart';

class Pengaturan extends StatefulWidget {
  const Pengaturan({super.key});

  @override
  PengaturanState createState() => PengaturanState();
}

class PengaturanState extends State<Pengaturan> {
  int _selectedIndex = 2;
  final authService = AuthService();

  bool _isDarkMode = false;

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Beranda()));
        break;
      case 1:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Translate()));
        break;
      case 2:
        break;
      case 3:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Profil()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Color(0x703F51B5))),
            color: Color(0xFFFAFAFA),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
          child: Center(
            child: Text(
              "Pengaturan",
              style: GoogleFonts.lexendDeca(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sectionTitle("Akun"),
                sectionBox([
                  menuItem(
                    "Edit Profil",
                    true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfile(
                            name: '',
                            email: '',
                            username: '',
                            imageUrl: '',
                          ),
                        ),
                      );
                    },
                  ),
                  menuItem(
                    "Tema",
                    false,
                    isSwitch: true,
                    switchValue: _isDarkMode,
                    onSwitchChanged: (value) {
                      setState(() {
                        _isDarkMode = value;
                      });
                      // TODO: Implementasikan logika perubahan tema di sini
                    },
                  ),
                  menuItem("Ketentuan Penggunaan", true, onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const Ketentuanpengguna()));
                  }),
                  menuItem("Kebijakan Privasi", true, onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const Kebijakanprivasi()));
                  }),
                ]),
                sectionTitle("Dukungan"),
                sectionBox([
                  menuItem("Bantuan", true, onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const Bantuan()));
                  }),
                  menuItem("Saran", true, onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const Saran()));
                  }),
                ]),
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: TextButton(
                      style: TextButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF3F51B5)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                      ),
                      onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text(
                              'Konfirmasi',
                              style: GoogleFonts.lexendDeca(fontWeight: FontWeight.bold),
                            ),
                            content: Text(
                              'Apakah kamu yakin ingin keluar?',
                              style: GoogleFonts.lexendDeca(),
                            ),
                            actions: [
                              TextButton(
                                child: Text(
                                  'Tidak',
                                  style: GoogleFonts.lexendDeca(color: Colors.grey),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop(); 
                                },
                              ),
                              TextButton(
                                child: Text(
                                  'Ya',
                                  style: GoogleFonts.lexendDeca(color: const Color(0xFF3F51B5)),
                                ),
                                onPressed: () async {
                                  Navigator.of(context).pop(); 
                                  await authService.signOut();
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(builder: (context) => const Splashscreen()),
                                    (route) => false,
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                      child: Text(
                        "Keluar",
                        style: GoogleFonts.lexendDeca(
                          color: const Color(0xFF3F51B5),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF3F51B5),
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, -2)),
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

  Widget sectionTitle(String title) => Container(
        margin: const EdgeInsets.only(bottom: 9, left: 21),
        child: Text(
          title,
          style: GoogleFonts.lexendDeca(
            color: Colors.black,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      );

  Widget sectionBox(List<Widget> children) => Container(
        margin: const EdgeInsets.only(bottom: 31, left: 20, right: 20),
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF3F51B5), width: 1),
          borderRadius: BorderRadius.circular(9),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      );

  Widget menuItem(String title, bool showArrow,
      {bool isSwitch = false,
      bool switchValue = false,
      ValueChanged<bool>? onSwitchChanged,
      VoidCallback? onTap}) {
    return InkWell(
      onTap: isSwitch ? null : onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
        width: double.infinity,
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.lexendDeca(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (isSwitch)
              Switch(
                value: switchValue,
                onChanged: onSwitchChanged,
                activeColor: const Color(0xFF3F51B5),
              )
            else if (showArrow)
              const Icon(Icons.chevron_right, color: Colors.black),
          ],
        ),
      ),
    );
  }
}