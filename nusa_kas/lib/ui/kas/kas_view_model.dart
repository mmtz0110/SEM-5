import 'package:flutter/foundation.dart';

import '../../data/repositories/transaksi_repository.dart';
import '../../domain/kas_calculator.dart';
import '../../domain/models/transaksi.dart';

/// Format angka menjadi rupiah tanpa desimal, contoh: Rp 10.000.
String formatRupiah(int nilai) {
  final negatif = nilai < 0;
  final digit = nilai.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digit.length; i++) {
    if (i > 0 && (digit.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(digit[i]);
  }
  return '${negatif ? '-' : ''}Rp $buffer';
}

class KasViewModel extends ChangeNotifier {
  KasViewModel({TransaksiRepository? repository})
      : _repository = repository ?? TransaksiRepository();

  final TransaksiRepository _repository;
  int _nomorUrut = 0;

  KasCalculator get kalkulator =>
      KasCalculator(() => _repository.ambilSemua());

  List<Transaksi> get daftarTransaksi => _repository.ambilSemua();

  int get saldo => kalkulator.hitungSaldo();
  int get totalPemasukan => kalkulator.totalPemasukan();
  int get totalPengeluaran => kalkulator.totalPengeluaran();

  /// Menyimpan transaksi baru. Mengembalikan pesan kesalahan bila ditolak.
  String? tambahTransaksi({
    required String keterangan,
    required int nominal,
    required JenisTransaksi jenis,
    DateTime? tanggal,
  }) {
    final error = kalkulator.validasiTambah(nominal: nominal, jenis: jenis);
    if (error != null) {
      return error;
    }

    _nomorUrut++;
    _repository.simpan(
      Transaksi(
        id: 'trx-$_nomorUrut',
        keterangan: keterangan.trim(),
        nominal: nominal,
        jenis: jenis,
        tanggal: tanggal ?? DateTime.now(),
      ),
    );
    notifyListeners();
    return null;
  }

  void hapusTransaksi(String id) {
    _repository.hapus(id);
    notifyListeners();
  }
}
