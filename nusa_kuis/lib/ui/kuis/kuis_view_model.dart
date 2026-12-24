import 'package:flutter/foundation.dart';

import '../../domain/models/soal.dart';

/// Status permainan kuis: soal aktif, jawaban terpilih, dan skor.
class KuisViewModel extends ChangeNotifier {
  KuisViewModel({required List<Soal> daftarSoal})
      : assert(daftarSoal.isNotEmpty, 'Daftar soal tidak boleh kosong.'),
        _daftarSoal = List<Soal>.unmodifiable(daftarSoal);

  final List<Soal> _daftarSoal;
  int _indeks = 0;
  int _skor = 0;
  int? _pilihanTerpilih;
  bool _sudahMenjawab = false;

  List<Soal> get daftarSoal => _daftarSoal;

  /// Indeks soal yang sedang tampil, mulai dari 0.
  int get indeks => _indeks;

  int get jumlahSoal => _daftarSoal.length;

  Soal get soalSaatIni => _daftarSoal[_indeks];

  int get skor => _skor;

  /// Poin untuk setiap jawaban benar. Total soal 4, jadi tiap soal bernilai 25.
  int get poinPerSoal => 100 ~/ _daftarSoal.length;

  int get skorMaksimal => poinPerSoal * _daftarSoal.length;

  /// Indeks pilihan yang dipilih. `null` jika belum menjawab atau waktu habis.
  int? get pilihanTerpilih => _pilihanTerpilih;

  bool get sudahMenjawab => _sudahMenjawab;

  bool get soalTerakhir => _indeks == _daftarSoal.length - 1;

  bool get jawabanBenar => _pilihanTerpilih == soalSaatIni.jawabanBenar;

  /// Mencatat jawaban pengguna. Jawaban kedua untuk soal yang sama diabaikan.
  void pilihJawaban(int indeksPilihan) {
    if (_sudahMenjawab) return;
    if (indeksPilihan < 0 || indeksPilihan >= soalSaatIni.pilihan.length) {
      return;
    }
    _pilihanTerpilih = indeksPilihan;
    _sudahMenjawab = true;
    if (indeksPilihan == soalSaatIni.jawabanBenar) {
      _skor += poinPerSoal;
    }
    notifyListeners();
  }

  /// Dipanggil saat bar waktu habis. Waktu habis dihitung sebagai salah.
  void waktuHabis() {
    if (_sudahMenjawab) return;
    _pilihanTerpilih = null;
    _sudahMenjawab = true;
    notifyListeners();
  }

  /// Pindah ke soal berikutnya.
  ///
  /// Mengembalikan `false` jika soal ini adalah soal terakhir.
  bool lanjut() {
    if (soalTerakhir) return false;
    _indeks++;
    _pilihanTerpilih = null;
    _sudahMenjawab = false;
    notifyListeners();
    return true;
  }
}
