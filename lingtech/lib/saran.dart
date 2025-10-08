import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Saran extends StatefulWidget {
  const Saran({super.key});

  @override
  State<Saran> createState() => _SaranState();
}

class _SaranState extends State<Saran> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController saranController = TextEditingController();

  bool isButtonEnabled = false;
  bool isLoading = false;

  void validateFields() {
    setState(() {
      isButtonEnabled =
          emailController.text.isNotEmpty && saranController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    saranController.dispose();
    super.dispose();
  }

  Future<void> kirimSaran() async {
  final nama = namaController.text.trim();
  final email = emailController.text.trim();
  final saran = saranController.text.trim();

  if (email.isNotEmpty && saran.isNotEmpty) {
    setState(() {
      isLoading = true;
    });

    // Simulasi delay agar terlihat seperti proses pengiriman
    await Future.delayed(Duration(seconds: 1));

    setState(() {
      namaController.clear();
      emailController.clear();
      saranController.clear();
      isButtonEnabled = false;
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saran berhasil dikirim! Terima kasih.'),
        backgroundColor: Colors.green.shade600,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Email dan Saran wajib diisi.'),
        backgroundColor: Colors.red.shade400,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0x703F51B5))),
                color: Color(0xFFFAFAFA),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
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
                  const SizedBox(width: 10),
                  Text(
                    "Saran",
                    style: GoogleFonts.lexendDeca(
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/tablet.png",
                          width: 95,
                          height: 80,
                          fit: BoxFit.fill,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          margin: const EdgeInsets.only(top: 24),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xB3FFC107),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                            ),
                          ),
                          child: Text(
                            "Kami di Lingtech sangat menghargai\nsetiap saran, kritik, dan masukan dari\nAnda sebagai pengguna.\nMasukan Anda sangat penting bagi\nkami untuk terus memperbaiki\nfitur, kenyamanan, dan\nkualitas aplikasi ini.",
                            style: GoogleFonts.lexendDeca(
                              fontSize: 11,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    sectionTitle("Kenapa Memberikan Saran?", "assets/kenapa.png"),
                    sectionDescription(
                      "Saran Anda membantu kami untuk:\n"
                      "• Menemukan dan memperbaiki bug atau masalah dalam aplikasi.\n"
                      "• Menambahkan fitur baru yang Anda butuhkan.\n"
                      "• Membuat aplikasi ini lebih mudah digunakan dan lebih bermanfaat.\n"
                      "• Meningkatkan kualitas latihan dan materi dalam aplikasi.",
                    ),

                    sectionTitle("Privasi Anda Terjaga", "assets/privasi.png"),
                    sectionDescription(
                      "Saran yang Anda kirim tidak akan dipublikasikan tanpa izin Anda. Kami tidak mengumpulkan data pribadi dari formulir saran, kecuali Anda memilih untuk menyertakan nama atau email. Masukan hanya digunakan secara internal untuk pengembangan aplikasi.",
                    ),

                    sectionTitle("Kirimkan Saran Anda", "assets/saran.png"),
                    sectionDescription(
                      "Silakan tulis saran, komentar, atau ide Anda di bawah ini. Anda bebas menyampaikan apa pun yang menurut Anda bisa membuat Lingtech lebih baik.",
                    ),

                    const SizedBox(height: 16),

                    Text("Nama:", style: GoogleFonts.lexendDeca()),
                    const SizedBox(height: 6),
                    TextField(
                      controller: namaController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.indigo.shade200,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text("Email:", style: GoogleFonts.lexendDeca()),
                    const SizedBox(height: 6),
                    TextField(
                      controller: emailController,
                      onChanged: (value) => validateFields(),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.indigo.shade200,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text("Masukkan Saran Anda", style: GoogleFonts.lexendDeca()),
                    const SizedBox(height: 6),
                    TextField(
                      controller: saranController,
                      maxLines: 5,
                      onChanged: (value) => validateFields(),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.indigo.shade200,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.info_outline,
                            size: 20, color: Colors.grey),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            "Kami menghargai privasi Anda. Saran Anda hanya digunakan untuk pengembangan aplikasi.",
                            style: GoogleFonts.lexendDeca(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: isButtonEnabled && !isLoading ? kirimSaran : null,
                        child: Opacity(
                          opacity: isButtonEnabled ? 1.0 : 0.5,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF3F51B5), Color(0xFFFFC107)],
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  offset: Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: isLoading
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      color: Colors.black,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    "Kirim",
                                    style: GoogleFonts.lexendDeca(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    sectionTitle("Terima Kasih!", "assets/makasih.png"),
                    sectionDescription(
                      "Kami membaca setiap saran yang masuk dengan sungguh-sungguh. Meskipun tidak semua bisa segera kami wujudkan, kami berkomitmen untuk terus meningkatkan kualitas aplikasi berdasarkan masukan dari Anda.",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title, String assetPath) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 6, top: 16),
      child: Row(
        children: [
          Image.asset(assetPath, width: 24, height: 24),
          const SizedBox(width: 8),
          Text(
            title,
            style: GoogleFonts.lexendDeca(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionDescription(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 36, right: 12, top: 6),
      child: Text(
        text,
        style: GoogleFonts.lexendDeca(fontSize: 11, height: 1.5),
      ),
    );
  }
}