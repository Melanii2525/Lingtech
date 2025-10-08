import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Import halaman-halaman aplikasi kamu
import 'splashscreen.dart';
import 'animasi1.dart';
import 'animasi2.dart';
import 'animasi3.dart';
import 'welcome.dart';
import 'masuk.dart';
import 'daftar.dart';
import 'pilihan_dm.dart';
import 'aplikasi.dart';
import 'alasan.dart';
import 'level.dart';
import 'ayobelajar.dart';
import 'tujuan.dart';
import 'angka.dart';
import 'huruf.dart';
import 'pengaturan.dart';
import 'profil.dart';
import 'bantuan.dart';
import 'ketentuanpengguna.dart';
import 'kebijakanprivasi.dart';
import 'saran.dart';
import 'beranda.dart';
import 'translate.dart';
import 'hari_bulan.dart';
import 'buah.dart';
import 'keluarga.dart';
import 'warna.dart';
import 'hewan.dart';
import 'benda.dart';
import 'to_be.dart';
import 'aktivitasharian.dart';
import 'contoh.dart';
import 'tunggal.dart';
import 'simple_tense.dart';
import 'ekspresi.dart';
import 'tenses.dart';
import 'percakapan.dart';
import 'forvsinfor.dart';

// Latihan
import 'latihan/latihan-huruf.dart';
import 'latihan/latihan-angka.dart';
import 'latihan/latihan-hari_bulan.dart';
import 'latihan/latihan-buah.dart';
import 'latihan/latihan-hewan.dart';
import 'latihan/latihan-warna.dart';
import 'latihan/latihan-keluarga.dart';
import 'latihan/latihan-benda.dart';
import 'latihan/latihan-to_be.dart';
import 'latihan/latihan-aktivitas.dart';
import 'latihan/latihan-tunggal.dart';
import 'latihan/latihan-simple.dart';
import 'latihan/latihan-ekspresi.dart';
import 'latihan/latihan-tenses.dart';
import 'latihan/latihan-percakapan.dart';
import 'latihan/latihan-forvsinfor.dart';
import 'editprofile.dart';

const firebaseConfig = FirebaseOptions(
  apiKey: "YOUR_API_KEY",
  appId: "YOUR_APP_ID",
  messagingSenderId: "YOUR_MESSAGING_SENDER_ID",
  projectId: "YOUR_PROJECT_ID",
  storageBucket: "YOUR_STORAGE_BUCKET",
  authDomain: "YOUR_AUTH_DOMAIN",
  databaseURL: "YOUR_DATABASE_URL",
  measurementId: "YOUR_MEASUREMENT_ID",
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: firebaseConfig);
  await Supabase.initialize(
    url: "https://ojidpxcvyrczfczbbwru.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9qaWRweGN2eXJjemZjemJid3J1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDcxOTQ3NzEsImV4cCI6MjA2Mjc3MDc3MX0.h5OGUfkDBiQ4Dldja4VJDd4evt4GDN1tkc8SnAJNRlI",
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LingTech',
      debugShowCheckedModeBanner: false,
      initialRoute: '/splashscreen',
      routes: {
        '/splashscreen': (context) => const Splashscreen(),
        '/animasi1': (context) => const Animasi1(),
        '/animasi2': (context) => const Animasi2(),
        '/animasi3': (context) => const Animasi3(),
        '/welcome': (context) => const Welcome(),
        '/masuk': (context) => const Masuk(),
        '/daftar': (context) => const Daftar(),
        '/pilihan_dm': (context) => const Pilihan_dm(),
        '/aplikasi': (context) => const Aplikasi(),
        '/alasan': (context) => const Alasan(),
        '/level': (context) => const Level(),
        '/ayobelajar': (context) => const Ayobelajar(),
        '/tujuan': (context) => const Tujuan(),
        '/pengaturan': (context) => const Pengaturan(),
        '/profil': (context) => const Profil(),
        '/bantuan': (context) => const Bantuan(),
        '/ketentuanpengguna': (context) => const Ketentuanpengguna(),
        '/kebijakanprivasi': (context) => const Kebijakanprivasi(),
        '/saran': (context) => const Saran(),
        '/beranda': (context) => const Beranda(),
        '/translate': (context) => const Translate(),
        '/huruf': (context) => const Huruf(),
        '/angka': (context) => const Angka(),
        '/hari_bulan': (context) => const HariBulan(),
        '/buah': (context) => const Buah(),
        '/keluarga': (context) => const Keluarga(),
        '/warna': (context) => const Warna(),
        '/hewan': (context) => const Hewan(),
        '/benda': (context) => const Benda(),
        '/to_be': (context) => const ToBe(),
        '/aktivitasharian': (context) => const AktivitasHarian(),
        '/contoh': (context) => const ContohSoal(),
        '/tunggal': (context) => const TunggalJamak(),
        '/simple_tense': (context) => const SimpleTense(),
        '/ekspresi': (context) => const Ekspresi(),
        '/tenses': (context) => const Tenses(),
        '/percakapan': (context) => const Percakapan(),
        '/forvsinfor': (context) => const Forvsinfor(),

        '/latihan-huruf': (context) => const LatihanHuruf(),
        '/latihan-angka': (context) => const LatihanAngka(),
        '/latihan-hari_bulan': (context) => const LatihanHari_Bulan(),
        '/latihan-buah': (context) => const LatihanBuah(),
        '/latihan-hewan': (context) => const LatihanHewan(),
        '/latihan-warna': (context) => const LatihanWarna(),
        '/latihan-keluarga': (context) => const LatihanKeluarga(),
        '/latihan-benda': (context) => const LatihanBenda(),
        '/latihan-to_be': (context) => const LatihanTo_be(),
        '/latihan-aktivitas': (context) => const LatihanAktivitas(),
        '/latihan-tunggal': (context) => const LatihanTunggal(),
        '/latihan-simple': (context) => const LatihanSimple(),
        '/latihan-ekspresi': (context) => const LatihanEkspresi(),
        '/latihan-tenses': (context) => const LatihanTenses(),
        '/latihan-percakapan': (context) => const LatihanPercakapan(),
        '/latihan-forvsinfor': (context) => const LatihanForvsinfor(),

        // Tambahan route untuk editprofile dengan dummy data
        '/editprofile': (context) => EditProfile(
              name: '',
              email: '',
              username: '',
              imageUrl: null,
            ),
      },
    );
  }
}