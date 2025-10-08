import 'dart:convert'; // Untuk json.decode
import 'package:flutter/services.dart'; // Untuk rootBundle
import 'package:lingtech/models/soal.dart';

class SoalService {
  Future<List<Soal>> loadSoal(String kategori) async {
    switch (kategori) {
      case "Huruf":
        return _loadFromAsset('assets/data/huruf.json');
      case "Angka":
        return _loadFromAsset('assets/data/angka.json');
      case "Hari & Bulan":
        return _loadFromAsset('assets/data/hari_bulan.json');
      case "Buah":
        return _loadFromAsset('assets/data/buah.json');
      case "Hewan":
        return _loadFromAsset('assets/data/hewan.json');
      case "Warna":
        return _loadFromAsset('assets/data/warna.json');
      case "Keluarga":
        return _loadFromAsset('assets/data/keluarga.json');
      case "Benda":
        return _loadFromAsset('assets/data/benda.json');
      case "To, Be":
        return _loadFromAsset('assets/data/to_be.json');
      case "Aktivitas Harian":
        return _loadFromAsset('assets/data/aktivitas_harian.json');
      case "Bentuk Tunggal & Jamak":
        return _loadFromAsset('assets/data/jamak_tunggal.json');
      case "Simple Present Tense":
        return _loadFromAsset('assets/data/present_tense.json');
      case "Ekspresi":
        return _loadFromAsset('assets/data/ekspresi.json');
      case "Tenses dasar":
        return _loadFromAsset('assets/data/tenses.json');
      case "Percakapan sehari-hari":
        return _loadFromAsset('assets/data/percakapan.json');
      case "Formal & Informal Expressions":
        return _loadFromAsset('assets/data/forvsinfor.json');
      default:
        return [];
    }
  }

  Future<List<Soal>> _loadFromAsset(String path) async {
    String jsonString = await rootBundle.loadString(path);
    List<dynamic> jsonData = json.decode(jsonString);
    return jsonData.map((item) => Soal.fromJson(item)).toList();
  }
}