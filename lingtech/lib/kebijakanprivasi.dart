import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Kebijakanprivasi extends StatefulWidget {
  const Kebijakanprivasi({super.key});

  @override
  State<Kebijakanprivasi> createState() => _KebijakanprivasiState();
}

class _KebijakanprivasiState extends State<Kebijakanprivasi> {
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
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Icon(
                      Icons.arrow_back,
                      size: 40,
                      color: Color(0xB3FFC107),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Kebijakan Privasi",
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
                    // Gambar dan deskripsi pembuka
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(width: 8),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Terakhir diperbarui:",
                                  style: GoogleFonts.lexendDeca(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Kami di Lingtech menghargai dan menjaga privasi pengguna kami. Kebijakan privasi ini menjelaskan bagaimana kami mengumpulkan, menggunakan, menyimpan, dan mengungkapkan informasi Anda ketika Anda menggunakan aplikasi Lingtech.\n"
                                  "Dengan menggunakan aplikasi kami, Anda menyetujui pengumpulan dan penggunaan informasi sesuai dengan kebijakan ini. Harap luangkan waktu untuk membaca dengan seksama.",
                                  style: GoogleFonts.lexendDeca(fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    sectionTitle("1. Informasi yang Kami Kumpulkan"),
                    sectionDescription(
                      "Kami hanya mengumpulkan informasi yang benar-benar diperlukan untuk mendukung layanan kami kepada Anda. Jenis data yang dikumpulkan meliputi:\n"
                      "• Email: Diperlukan untuk proses registrasi, autentikasi pengguna (login), pemulihan akun, dan komunikasi internal.\n"
                      "• Informasi penggunaan: Data anonim tentang cara Anda menggunakan aplikasi, termasuk halaman yang dikunjungi, fitur yang digunakan, dan waktu penggunaan. Ini membantu kami memahami kebutuhan pengguna dan meningkatkan layanan.\n"
                      "Kami tidak mengumpulkan nama lengkap, nomor telepon, alamat rumah, atau data sensitif lainnya tanpa izin eksplisit dari Anda.",
                    ),

                    sectionTitle("2. Cara Kami Menggunakan Informasi Anda"),
                    sectionDescription(
                      "Informasi yang kami kumpulkan akan digunakan untuk:\n"
                      "• Mengelola akun pengguna dan proses login.\n"
                      "• Menyediakan akses ke fitur kamus digital dan latihan soal.\n"
                      "• Meningkatkan fungsionalitas dan performa aplikasi.\n"
                      "• Menyediakan dukungan dan layanan pelanggan.\n"
                      "• Mengirim pembaruan aplikasi dan notifikasi terkait layanan (jika diaktifkan).\n"
                      "Kami tidak menjual, menyewakan, atau memperdagangkan informasi pribadi Anda kepada pihak ketiga untuk tujuan komersial.",
                    ),

                    sectionTitle("3. Penggunaan Layanan Pihak Ketiga"),
                    sectionDescription(
                      "Lingtech dapat menggunakan layanan pihak ketiga untuk membantu pengoperasian aplikasi, seperti:\n"
                      "• Layanan autentikasi atau basis data cloud (misalnya Firebase): Untuk penyimpanan data pengguna dan otentikasi akun.\n"
                      "• API bahasa atau penerjemahan: Untuk mendukung fitur kamus atau latihan interaktif.\n"
                      "Layanan pihak ketiga yang digunakan oleh kami diwajibkan untuk mematuhi kebijakan privasi mereka masing-masing dan menjaga kerahasiaan data Anda sesuai hukum yang berlaku.",
                    ),

                    sectionTitle("4. Penyimpanan dan Keamanan Data"),
                    sectionDescription(
                      "Kami mengambil langkah-langkah teknis dan organisasi untuk melindungi data pribadi Anda, termasuk:\n"
                      "• Penggunaan protokol enkripsi selama transmisi data.\n"
                      "• Pembatasan akses internal terhadap data pengguna.\n"
                      "• Pemantauan terhadap akses yang mencurigakan.\n"
                      "Namun, Anda perlu memahami bahwa tidak ada sistem penyimpanan elektronik atau transmisi data melalui internet yang sepenuhnya aman. Oleh karena itu, kami tidak dapat menjamin keamanan mutlak.",
                    ),

                    sectionTitle("5. Hak Pengguna"),
                    sectionDescription(
                      "Sebagai pengguna Lingtech, Anda memiliki hak-hak berikut:\n"
                      "• Akses: Anda dapat meminta salinan informasi pribadi Anda yang kami simpan.\n"
                      "• Perbaikan: Anda dapat meminta pembaruan atau koreksi terhadap data pribadi yang tidak akurat.\n"
                      "• Penghapusan: Anda dapat meminta agar akun dan data pribadi Anda dihapus secara permanen.\n"
                      "Untuk menggunakan hak-hak ini, Anda dapat menghubungi kami melalui informasi kontak yang tersedia dalam aplikasi.",
                    ),

                    sectionTitle("6. Kebijakan untuk Anak-Anak"),
                    sectionDescription(
                      "Aplikasi Lingtech tidak ditujukan untuk anak-anak di bawah usia 13 tahun. Kami tidak secara sadar mengumpulkan informasi pribadi dari anak di bawah usia tersebut.\n"
                      "Jika kami mengetahui bahwa kami telah mengumpulkan informasi dari anak di bawah usia 13 tahun tanpa izin orang tua atau wali, kami akan segera menghapus informasi tersebut dari sistem kami.",
                    ),

                    sectionTitle("7. Perubahan Kebijakan Privasi"),
                    sectionDescription(
                      "Kami dapat memperbarui Kebijakan Privasi ini sewaktu-waktu untuk mencerminkan perubahan dalam praktik kami atau peraturan yang berlaku. Jika terdapat perubahan signifikan, kami akan memberi tahu Anda melalui aplikasi atau melalui email (jika tersedia).\n"
                      "Versi terbaru akan selalu tersedia di dalam aplikasi dan/atau situs web resmi kami.",
                    ),
                    const SizedBox(height: 20),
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

  Widget sectionTitle(String title, [String? iconPath]) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 6, top: 16),
      child: Row(
        children: [
          if (iconPath != null) ...[
            Image.asset(
              iconPath,
              width: 24,
              height: 24,
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.lexendDeca(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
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