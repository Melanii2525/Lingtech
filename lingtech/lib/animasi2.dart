import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Animasi2 extends StatefulWidget {
  const Animasi2({super.key});

  @override
  Animasi2State createState() => Animasi2State();
}

class Animasi2State extends State<Animasi2> with SingleTickerProviderStateMixin {
  double _scale = 1.0;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.9,
      upperBound: 1.0,
    );
    _controller.addListener(() {
      setState(() {
        _scale = _controller.value;
      });
    });
    _controller.value = 1.0;
  }

  void _onTap() async {
    await _controller.reverse(); // animasi mengecil
    await _controller.forward(); // kembali ke ukuran normal
    Navigator.pushNamed(context, '/animasi3'); // navigasi ke halaman berikutnya
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFFFFFFF),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 100),
                Center(
                  child: SizedBox(
                    width: 233,
                    height: 233,
                    child: Image.asset(
                      "assets/silahkan.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  "Belajar dengan Konteks",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lexendDeca(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF3F51B5),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Setiap kata dilengkapi dengan contoh\npenggunaan, pengucapan, dan arti sehingga\nkamu belajar dengan lebih menyeluruh.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lexendDeca(
                    fontSize: 15,
                    color: const Color(0xFF1C1C1C),
                  ),
                ),
                const SizedBox(height: 60),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 39),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Selanjutnya",
                          style: GoogleFonts.lexendDeca(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF3F51B5),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: _onTap,
                        child: Transform.scale(
                          scale: _scale,
                          child: Container(
                            width: 77,
                            height: 77,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xE63F51B5),
                                  const Color(0xBFFFFC107),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_forward,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}