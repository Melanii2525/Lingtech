import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Tambahkan import ini

class Ketentuanpengguna extends StatefulWidget {
  const Ketentuanpengguna({super.key});

  @override
  State<Ketentuanpengguna> createState() => _KetentuanpenggunaState();
}

class _KetentuanpenggunaState extends State<Ketentuanpengguna> {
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
                    "Ketentuan Pengguna",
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
                    // Deskripsi
                    const SizedBox(height: 12),
                    Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/api.png", 
                                width: 20,
                                height: 20,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Terima kasih telah menggunakan",
                                style: GoogleFonts.lexendDeca(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Image.asset(
                                "assets/api.png",
                                width: 20,
                                height: 20,
                              ),
                            ],
                          ),
                          Text(
                            "aplikasi Lingtech!",
                            style: GoogleFonts.lexendDeca(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              "Dengan mengakses atau menggunakan aplikasi Lingtech, Anda dianggap telah membaca, memahami, dan menyetujui Ketentuan Penggunaan ini. Bila Anda tidak menyetujui salah satu ketentuan, mohon untuk tidak melanjutkan penggunaan aplikasi.",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.lexendDeca(fontSize: 11, height: 1.5),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              "Dengan mengakses atau menggunakan aplikasi Lingtech, Anda dianggap telah membaca, memahami, dan menyetujui Ketentuan Penggunaan ini. Bila Anda tidak menyetujui salah satu ketentuan, mohon untuk tidak melanjutkan penggunaan aplikasi.",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.lexendDeca(fontSize: 11, height: 1.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    sectionTitle("Akun Pengguna", "assets/akun.png"),
                    sectionDescription(
                      "• Untuk menggunakan fitur penuh dari aplikasi Lingtech, Anda harus mendaftar menggunakan alamat email yang valid.\n"
                      "• Anda bertanggung jawab atas keamanan akun Anda, termasuk menjaga kerahasiaan kata sandi dan akses perangkat.\n"
                      "• Anda wajib memberikan informasi yang akurat dan terkini saat mendaftar.",
                    ),

                    sectionTitle("Batasan Usia", "assets/batasan.png"),
                    sectionDescription(
                      "Aplikasi Lingtech hanya boleh digunakan oleh individu berusia 13 tahun ke atas.\n"
                      "Dengan menggunakan aplikasi ini, Anda menyatakan bahwa Anda:\n" 
                      "• Berusia minimal 13 tahun.\n"
                      "• Memiliki hak hukum untuk menyetujui dan terikat oleh ketentuan ini.", 
                    ),

                    sectionTitle("Hak Pengguna", "assets/hak.png"),
                    sectionDescription(
                      "• Anda diberikan lisensi non-eksklusif, tidak dapat dipindah-tangankan, dan terbatas untuk menggunakan aplikasi Lingtech hanya untuk keperluan pribadi dan edukatif.\n"
                      "• Dilarang keras menggunakan aplikasi ini untuk tujuan komersial, penipuan, atau kegiatan ilegal.", 
                    ),

                    sectionTitle("Larangan Pengguna", "assets/larangan.png"),
                    sectionDescription(
                      "Anda tidak diperbolehkan untuk:\n"
                      "• Menyalin, mendistribusikan, atau memodifikasi konten aplikasi tanpa izin.\n"
                      "• Mengakses atau mencoba mengakses sistem secara tidak sah.\n"
                      "• Menggunakan aplikasi untuk menyebarkan konten spam, kebencian, atau konten tidak pantas lainnya.\n"
                      "• Mengganggu sistem atau layanan kami melalui virus atau cara-cara lainnya.",
                    ),

                    sectionTitle("Data & Privasi", "assets/data.png"),
                    sectionDescription(
                      "• Kami menghormati dan melindungi privasi Anda.\n"
                      "• Kami hanya mengumpulkan data yang diperlukan, seperti email dan progres belajar Anda, sesuai dengan [Kebijakan Privasi] aplikasi Lingtech.\n"
                      "• Kami tidak akan menjual atau menyebarkan data Anda kepada pihak ketiga tanpa izin Anda.",
                    ),

                    sectionTitle("Perubahan Layanan", "assets/perubahan.png"),
                    sectionDescription(
                      "• Kami berhak memperbarui, mengubah, atau menghentikan sebagian atau seluruh layanan dalam aplikasi sewaktu-waktu.\n"
                      "• Kami akan berusaha memberi pemberitahuan sebelumnya jika ada perubahan besar.",
                    ),

                    sectionTitle("Penangguhan atau Penghapusan Akun", "assets/penghapusan.png"),
                    sectionDescription(
                      "Kami berhak menangguhkan atau menghapus akun Anda jika:\n"
                      "• Melanggar ketentuan ini.\n"
                      "• Menyalahgunakan layanan.\n"
                      "• Menimbulkan gangguan atau kerusakan pada pengguna lain atau sistem kami.",
                    ),

                    sectionTitle("Kontak", "assets/kontak.png"),
                    sectionDescription(
                      "Untuk pertanyaan, saran, atau bantuan lebih lanjut, Anda dapat menghubungi kami melalui:\n"
                      "Email: [email kamu di sini]\n"
                      "Website: [alamat website kamu]",
                    ),

                    sectionTitle("Hukum yang Berlaku", "assets/hukum.png"),
                    sectionDescription(
                      "Ketentuan ini diatur dan ditafsirkan sesuai dengan hukum yang berlaku di Indonesia, tanpa memperhatikan konflik ketentuan hukum yang mungkin berlaku.",
                    ),

                    sectionDescription(
                      "Dengan melanjutkan penggunaan aplikasi Lingtech, Anda menyatakan telah membaca dan menyetujui seluruh ketentuan di atas.",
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