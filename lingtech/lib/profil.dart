import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingtech/beranda.dart';
import 'package:lingtech/pengaturan.dart';
import 'package:lingtech/translate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:lingtech/editprofile.dart';

class Profil extends StatefulWidget {
  const Profil({super.key});

  @override
  ProfilState createState() => ProfilState();
}

class ProfilState extends State<Profil> {
  int _selectedIndex = 3;

  String _name = "Pengguna";
  String _email = "email@contoh.com";
  String _username = "@username";
  ImageProvider? _profileImage = const AssetImage('assets/hore.png');

  Future<void> _loadUserProfile() async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user != null) {
      final response = await supabase
          .from('users')
          .select()
          .eq('id', user.id)
          .single();

      setState(() {
        _email = user.email ?? _email;
        _name = response['name'] ?? _name;
        _username = response['username'] != null
            ? "@${response['username']}"
            : _username;

        if (response['image'] != null &&
            response['image'].toString().isNotEmpty) {
          _profileImage = NetworkImage(response['image']);
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadUserProfile(); // refresh data saat halaman tampil kembali
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => const Beranda()));
        break;
      case 1:
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const Translate()));
        break;
      case 2:
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const Pengaturan()));
        break;
      case 3:
        // Sudah di halaman profil
        break;
    }
  }

  Color _generateColorFromName(String name) {
    final hash = name.runes.fold(0, (prev, char) => prev + char);
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.brown,
      Colors.indigo,
      Colors.cyan,
    ];
    return colors[hash % colors.length];
  }

  String _getInitials(String name) {
    final words = name.trim().split(' ');
    if (words.isEmpty) return "";
    if (words.length == 1) {
      return words[0].substring(0, 1).toUpperCase();
    } else {
      return (words[0].substring(0, 1) + words[1].substring(0, 1)).toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Colors.white,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(height: 207, color: const Color(0xFFFFD966)),
                    Positioned(
                      bottom: -75,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: (_profileImage == null ||
                                _profileImage is AssetImage)
                            ? (_name.isNotEmpty
                                ? CircleAvatar(
                                    radius: 75,
                                    backgroundColor:
                                        _generateColorFromName(_name),
                                    child: Text(
                                      _getInitials(_name),
                                      style: const TextStyle(
                                        fontSize: 40,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                : const CircleAvatar(
                                    radius: 75,
                                    backgroundImage:
                                        AssetImage('assets/hore.png'),
                                  ))
                            : CircleAvatar(
                                radius: 75, backgroundImage: _profileImage),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 90),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _name,
                      style: GoogleFonts.lexendDeca(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfile(
                              name: _name,
                              email: _email,
                              username: _username,
                              imageUrl: _profileImage is NetworkImage
                                  ? (_profileImage as NetworkImage).url
                                  : null,
                            ),
                          ),
                        );
                        if (result != null && result is Map<String, dynamic>) {
                          setState(() {
                            _name = result['name'] ?? _name;
                            _email = result['email'] ?? _email;
                            _username = result['username'] != null
                                ? "@${result['username']}"
                                : _username;

                            if (result['image'] != null &&
                                result['image'] is String) {
                              _profileImage = NetworkImage(result['image']);
                            }
                          });
                        }
                      },
                      child: Image.network(
                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/W9nGbquR6r/ctwkob9e_expires_30_days.png",
                        width: 19,
                        height: 19,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _email,
                  style:
                      GoogleFonts.lexendDeca(fontSize: 10, color: Colors.black),
                ),
                const SizedBox(height: 4),
                Text(
                  _username,
                  style: GoogleFonts.lexendDeca(
                      fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 21),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text("0",
                            style: GoogleFonts.lexendDeca(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text("Pengikut",
                            style: GoogleFonts.lexendDeca(fontSize: 10)),
                      ],
                    ),
                    Container(
                        margin: const EdgeInsets.symmetric(horizontal: 40),
                        width: 1,
                        height: 30,
                        color: Colors.black),
                    Column(
                      children: [
                        Text("0",
                            style: GoogleFonts.lexendDeca(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text("Mengikuti",
                            style: GoogleFonts.lexendDeca(fontSize: 10)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 39),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 17),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xCC3F51B5),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF3F51B5),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _bottomNavItem(0, 'assets/home.png', 'Beranda'),
              _bottomNavItem(1, 'assets/translate.png', 'Terjemah'),
              _bottomNavItem(2, 'assets/settings.png', 'Pengaturan'),
              _bottomNavItem(3, 'assets/profile.png', 'Profil'),
            ],
          ),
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
