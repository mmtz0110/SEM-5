import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kas/domain/kas_calculator.dart';
import 'package:nusa_kas/domain/models/transaksi.dart';

Transaksi trx(String id, int nominal, JenisTransaksi jenis) => Transaksi(
      id: id,
      keterangan: 'Transaksi $id',
      nominal: nominal,
      jenis: jenis,
      tanggal: DateTime(2026, 1, 1),
    );

void main() {
  group('KasCalculator', () {
    test('daftar kosong menghasilkan saldo, pemasukan, dan pengeluaran nol',
        () {
      final kalkulator = KasCalculator(() => []);

      expect(kalkulator.hitungSaldo(), 0);
      expect(kalkulator.totalPemasukan(), 0);
      expect(kalkulator.totalPengeluaran(), 0);
    });

    test('total pemasukan menjumlahkan semua pemasukan', () {
      final data = [
        trx('1', 100000, JenisTransaksi.pemasukan),
        trx('2', 25000, JenisTransaksi.pemasukan),
      ];
      final kalkulator = KasCalculator(() => data);

      expect(kalkulator.totalPemasukan(), 125000);
      expect(kalkulator.totalPengeluaran(), 0);
      expect(kalkulator.hitungSaldo(), 125000);
    });

    test('total pengeluaran menjumlahkan semua pengeluaran', () {
      final data = [
        trx('1', 200000, JenisTransaksi.pemasukan),
        trx('2', 50000, JenisTransaksi.pengeluaran),
        trx('3', 30000, JenisTransaksi.pengeluaran),
      ];
      final kalkulator = KasCalculator(() => data);

      expect(kalkulator.totalPengeluaran(), 80000);
      expect(kalkulator.hitungSaldo(), 120000);
    });

    test('saldo adalah pemasukan dikurangi pengeluaran', () {
      final data = [
        trx('1', 300000, JenisTransaksi.pemasukan),
        trx('2', 75000, JenisTransaksi.pengeluaran),
      ];
      final kalkulator = KasCalculator(() => data);

      expect(kalkulator.hitungSaldo(), 225000);
    });

    test('saldo negatif bila pengeluaran lebih besar dari pemasukan', () {
      final data = [
        trx('1', 10000, JenisTransaksi.pemasukan),
        trx('2', 40000, JenisTransaksi.pengeluaran),
      ];
      final kalkulator = KasCalculator(() => data);

      expect(kalkulator.hitungSaldo(), -30000);
    });

    test('menolak nominal nol', () {
      final kalkulator = KasCalculator(() => []);

      expect(
        kalkulator.validasiTambah(nominal: 0, jenis: JenisTransaksi.pemasukan),
        isNotNull,
      );
    });

    test('menolak nominal negatif', () {
      final kalkulator = KasCalculator(() => []);

      expect(
        kalkulator.validasiTambah(
          nominal: -5000,
          jenis: JenisTransaksi.pemasukan,
        ),
        isNotNull,
      );
    });

    test('menerima pemasukan tanpa saldo awal', () {
      final kalkulator = KasCalculator(() => []);

      expect(
        kalkulator.validasiTambah(
          nominal: 10000,
          jenis: JenisTransaksi.pemasukan,
        ),
        isNull,
      );
    });

    test('menolak pengeluaran yang melebihi saldo', () {
      final data = [trx('1', 50000, JenisTransaksi.pemasukan)];
      final kalkulator = KasCalculator(() => data);

      expect(
        kalkulator.validasiTambah(
          nominal: 50001,
          jenis: JenisTransaksi.pengeluaran,
        ),
        'Saldo tidak cukup untuk pengeluaran ini',
      );
    });

    test('menerima pengeluaran tepat sama dengan saldo (nilai batas)', () {
      final data = [trx('1', 50000, JenisTransaksi.pemasukan)];
      final kalkulator = KasCalculator(() => data);

      expect(
        kalkulator.validasiTambah(
          nominal: 50000,
          jenis: JenisTransaksi.pengeluaran,
        ),
        isNull,
      );
    });

    test('kalkulator memakai data terbaru dari sumber', () {
      final data = <Transaksi>[
        trx('1', 100000, JenisTransaksi.pemasukan),
      ];
      final kalkulator = KasCalculator(() => data);

      expect(kalkulator.hitungSaldo(), 100000);

      data.add(trx('2', 40000, JenisTransaksi.pengeluaran));

      expect(kalkulator.hitungSaldo(), 60000);
    });
  });
}
