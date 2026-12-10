import 'models/transaksi.dart';

/// Logika perhitungan kas, terpisah dari widget.
class KasCalculator {
  final List<Transaksi> Function() _sumber;

  /// [sumber] dipakai agar kalkulator selalu membaca data terbaru.
  const KasCalculator(this._sumber);

  /// Kumpulan transaksi saat ini.
  List<Transaksi> get transaksi => List.unmodifiable(_sumber());

  int totalPemasukan() => _sumber()
      .where((t) => t.jenis == JenisTransaksi.pemasukan)
      .fold(0, (total, t) => total + t.nominal);

  int totalPengeluaran() => _sumber()
      .where((t) => t.jenis == JenisTransaksi.pengeluaran)
      .fold(0, (total, t) => total + t.nominal);

  int hitungSaldo() => totalPemasukan() - totalPengeluaran();

  /// Mengembalikan pesan kesalahan, atau null bila transaksi boleh disimpan.
  String? validasiTambah({
    required int nominal,
    required JenisTransaksi jenis,
  }) {
    if (nominal <= 0) {
      return 'Nominal harus lebih besar dari nol';
    }
    if (jenis == JenisTransaksi.pengeluaran && nominal > hitungSaldo()) {
      return 'Saldo tidak cukup untuk pengeluaran ini';
    }
    return null;
  }
}
