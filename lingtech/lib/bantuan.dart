import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Tambahkan import ini

class Bantuan extends StatefulWidget {
  const Bantuan({super.key});

  @override
  State<Bantuan> createState() => _BantuanState();
}

class _BantuanState extends State<Bantuan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Navbar atas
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
                      Navigator.pop(context);  // This will navigate back to the previous screen
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      size: 40,
                      color: Color(0xB3FFC107), // Yellowish color
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Bantuan",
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
                    // Gambar dan deskripsi
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/yes.png", 
                          width: 110,
                          height: 110,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Selamat datang di halaman Bantuan Lingtech!",
                                  style: GoogleFonts.lexendDeca(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Lingtech adalah aplikasi pembelajaran interaktif yang menggabungkan konsep kamus tematik dan game edukasi. Dirancang khusus untuk pelajar di atas usia 13 tahun, Lingtech membuat proses belajar kata-kata baru jadi lebih menyenangkan dan menantang melalui sistem soal, level, dan poin.",
                                  style: GoogleFonts.lexendDeca(fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    sectionTitle("Tujuan Lingtech", "assets/tujuan.png"),
                    sectionDescription(
                      "Lingtech adalah aplikasi pembelajaran interaktif yang menggabungkan konsep kamus tematik dan game edukasi. Dirancang khusus untuk pelajar di atas usia 13 tahun, Lingtech membuat proses belajar kata-kata baru jadi lebih menyenangkan dan menantang melalui sistem soal, level, dan poin.",
                    ),

                    sectionTitle("Fitur Utama Lingtech", "assets/fitur.png"),
                    sectionDescription(
                      "1. Kamus Tematik Interaktif\n"
                      "- Menyediakan daftar kata berdasarkan kategori (misalnya: alam, teknologi, kesehatan, dll.)\n"
                      "- Setiap kata memiliki arti, penjelasan singkat, dan contoh penggunaan\n"
                      "- Disusun secara sederhana agar mudah dipahami pengguna remaja dan dewasa\n\n"
                      "2. Latihan Soal dan Mini Game\n"
                      "- Latihan soal pilihan ganda untuk menguji pemahaman arti kata\n"
                      "- Soal tersedia dalam bentuk kuis cepat, cocok untuk latihan harian\n"
                      "- Leveling system: pengguna naik level seiring menyelesaikan soal dengan benar\n"
                      "- Hadiah poin untuk membuka konten baru (misalnya kata sulit, mode tantangan, dll.)\n\n"
                      "3. Sistem Akun dan Progress\n"
                      "- Pengguna dapat membuat akun menggunakan email\n"
                      "- Progres pengguna disimpan secara otomatis\n"
                      "- Fitur leaderboard dan pencapaian (achievement)\n\n"
                      "4. Tampilan Sederhana dan Ramah Pengguna\n"
                      "- UI dirancang khusus untuk mudah dipahami oleh remaja\n"
                      "- Navigasi cepat untuk berpindah dari kamus ke latihan\n"
                      "- Mode gelap dan terang",
                    ),

                    sectionTitle("Pertanyaan Umum (FAQ)", "assets/pertanyaan.png"),
                    sectionDescription(
                      "Q : Apakah Lingtech bisa menerjemahkan kata?\n"
                      "A : Tidak. Lingtech bukan aplikasi translator. Kami fokus pada pembelajaran arti kata secara tematik dan pengujian lewat soal, bukan menerjemahkan antar bahasa.\n\n"
                      "Q : Apakah bisa digunakan tanpa internet?\n"
                      "A : Untuk beberapa bagian, seperti melihat kamus yang sudah diunduh, bisa saja tanpa internet. Tapi latihan soal dan progres akun memerlukan koneksi agar tersimpan dengan baik.\n\n"
                      "Q : Apakah data saya disimpan dengan aman?\n"
                      "A : Ya. Kami hanya menyimpan data yang diperlukan seperti email dan progres akun. Data tidak akan dijual atau dibagikan ke pihak ketiga.\n\n"
                      "Q : Bagaimana cara membuka level baru?\n"
                      "A : Anda bisa membuka level baru setelah menyelesaikan serangkaian soal atau mencapai jumlah poin tertentu. Level memiliki tingkat kesulitan yang berbeda.\n\n"
                      "Q : Apakah aplikasi ini gratis?\n"
                      "A : Ya, Lingtech tersedia secara gratis. Fitur-fitur utama dapat digunakan tanpa biaya. Jika nanti ada fitur premium, pengguna akan diberi informasi dengan jelas.",
                    ),

                    sectionTitle("Tips & Solusi Masalah", "assets/tips1.png"),
                    sectionDescription(
                      "Aplikasi tidak berjalan dengan lancar?\n"
                      "• Pastikan perangkat Anda memiliki ruang penyimpanan cukup\n"
                      "• Gunakan versi terbaru dari aplikasi\n"
                      "• Tutup aplikasi lalu buka kembali\n\n"
                      "Soal tidak muncul atau error?\n"
                      "• Periksa koneksi internet Anda\n"
                      "• Logout dan login ulang jika perlu\n"
                      "• Coba bersihkan cache aplikasi dari pengaturan perangkat\n\n"
                      "Lupa kata sandi atau akun?\n"
                      "• Gunakan opsi Lupa Kata Sandi saat login\n"
                      "• Jika tetap gagal, hubungi kami lewat email",
                    ),

                    sectionTitle("Tips & Solusi Masalah", "assets/tips2.png"),
                    sectionDescription(
                      "Jika Anda memiliki pertanyaan lain, mengalami masalah teknis, atau ingin memberikan masukan, silakan hubungi kami:\n"
                      "• Email: [email kamu di sini]\n"
                      "• Website: [website kamu di sini]\n"
                      "Balasan akan dikirim dalam waktu maksimal 2x24 jam (hari kerja)",
                    ),

                    sectionTitle("Tips Menggunakan Lingtech", "assets/tips3.png"),
                    sectionDescription(
                      "• Cobalah menyelesaikan latihan setiap hari untuk naik level\n"
                      "• Tandai kata-kata yang sulit agar bisa dipelajari ulang\n"
                      "• Beri jeda istirahat agar tidak kelelahan belajar\n"
                      "• Ajak temanmu ikut main dan belajar bareng!",
                    ),

                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        "Lingtech adalah tempat belajar yang menyenangkan.\n"
                        "Jadikan setiap kata sebagai petualangan baru!",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.lexendDeca(
                          fontSize: 11,
                          color: Color(0xFF3F51B5),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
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
      padding: const EdgeInsets.only(left: 16, bottom: 6, top: 16), // Digeser masuk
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