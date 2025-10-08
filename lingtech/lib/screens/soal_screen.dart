import 'package:flutter/material.dart';
import 'package:lingtech/angka.dart';
import 'package:lingtech/benda.dart';
import 'package:lingtech/buah.dart';
import 'package:lingtech/hewan.dart';
import 'package:lingtech/huruf.dart';
import 'package:lingtech/keluarga.dart';
import 'package:lingtech/warna.dart';
import 'package:lingtech/hari_bulan.dart';
import 'package:lingtech/to_be.dart';
import 'package:lingtech/aktivitasharian.dart';
import 'package:lingtech/tunggal.dart';
import 'package:lingtech/simple_tense.dart';
import 'package:lingtech/ekspresi.dart';
import 'package:lingtech/tenses.dart';
import 'package:lingtech/percakapan.dart';
import 'package:lingtech/forvsinfor.dart';

class SoalScreen extends StatelessWidget {
  final String kategori;

  SoalScreen({required this.kategori});

  @override
  Widget build(BuildContext context) {
    // Menentukan halaman mana yang akan dibuka berdasarkan kategori
    Widget kategoriScreen;

    if (kategori == "Angka") {
      kategoriScreen = Angka(); // Pastikan AngkaScreen sudah dibuat
    } else if (kategori == "Huruf") {
      kategoriScreen = Huruf(); // Pastikan HurufScreen sudah dibuat
    } else if (kategori == "Buah") {
      kategoriScreen = Buah(); // Pastikan BuahScreen sudah dibuat
    } else if (kategori == "Hewan") {
      kategoriScreen = Hewan(); // Pastikan HewanScreen sudah dibuat
    } else if (kategori == "Warna") {
      kategoriScreen = Warna(); // Pastikan WarnaScreen sudah dibuat
    } else if (kategori == "Keluarga") {
      kategoriScreen = Keluarga(); // Pastikan KeluargaScreen sudah dibuat
    } else if (kategori == "Benda") {
      kategoriScreen = Benda(); // Pastikan BendaScreen sudah dibuat
    } else if (kategori == "Hari & Bulan") {
      kategoriScreen = HariBulan();
    } else if (kategori == "To, Be") {
      kategoriScreen = ToBe();
    } else if (kategori == "Aktivitas Harian") {
      kategoriScreen = AktivitasHarian();
    } else if (kategori == "Bentuk Tunggal & Jamak") {
      kategoriScreen = TunggalJamak();
    } else if (kategori == "Simple Present Tense") {
      kategoriScreen = SimpleTense();
    } else if (kategori == "Ekspresi") {
      kategoriScreen = Ekspresi();
    } else if (kategori == "Tenses dasar") {
      kategoriScreen = Tenses();
    } else if (kategori == "Percakapan sehari-hari") {
      kategoriScreen = Percakapan();
    } else if (kategori == "Formal & Informal Expressions") {
      kategoriScreen = Forvsinfor();
    } else {
      kategoriScreen = Center(child: Text("Kategori tidak ditemukan"));
    }
    return Scaffold(
      body: kategoriScreen, 
    );
  }
}
