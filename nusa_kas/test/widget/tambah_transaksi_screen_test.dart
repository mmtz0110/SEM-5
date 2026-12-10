import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kas/domain/models/transaksi.dart';
import 'package:nusa_kas/ui/kas/home_screen.dart';
import 'package:nusa_kas/ui/kas/kas_view_model.dart';

void main() {
  Future<void> bukaForm(WidgetTester tester, KasViewModel viewModel) async {
    await tester.pumpWidget(MaterialApp(home: HomeScreen(viewModel: viewModel)));
    await tester.tap(find.byKey(const Key('tombol_tambah')));
    await tester.pumpAndSettle();
  }

  Future<void> pilihJenis(WidgetTester tester, String label) async {
    await tester.tap(find.byKey(const Key('dropdown_jenis')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label).last);
    await tester.pumpAndSettle();
  }

  testWidgets('form kosong menampilkan pesan validasi dan tidak menyimpan',
      (tester) async {
    final viewModel = KasViewModel();
    await bukaForm(tester, viewModel);

    await tester.tap(find.byKey(const Key('tombol_simpan')));
    await tester.pumpAndSettle();

    expect(find.text('Keterangan wajib diisi'), findsOneWidget);
    expect(find.text('Nominal wajib diisi'), findsOneWidget);
    expect(viewModel.daftarTransaksi, isEmpty);
  });

  testWidgets('menambah pemasukan menampilkan transaksi dan saldo',
      (tester) async {
    final viewModel = KasViewModel();
    await bukaForm(tester, viewModel);

    await tester.enterText(
      find.byKey(const Key('input_keterangan')),
      'Iuran anggota',
    );
    await tester.enterText(find.byKey(const Key('input_nominal')), '150000');
    await tester.tap(find.byKey(const Key('tombol_simpan')));
    await tester.pumpAndSettle();

    expect(find.text('Iuran anggota'), findsOneWidget);
    expect(
      find.byKey(const Key('teks_saldo')),
      findsOneWidget,
    );
    expect(find.text('Rp 150.000'), findsWidgets);
  });

  testWidgets('pengeluaran melebihi saldo ditolak dengan pesan kesalahan',
      (tester) async {
    final viewModel = KasViewModel()
      ..tambahTransaksi(
        keterangan: 'Kas awal',
        nominal: 50000,
        jenis: JenisTransaksi.pemasukan,
      );
    await bukaForm(tester, viewModel);

    await tester.enterText(
      find.byKey(const Key('input_keterangan')),
      'Beli perlengkapan',
    );
    await tester.enterText(find.byKey(const Key('input_nominal')), '75000');
    await pilihJenis(tester, 'Pengeluaran');
    await tester.tap(find.byKey(const Key('tombol_simpan')));
    await tester.pumpAndSettle();

    expect(
      find.text('Saldo tidak cukup untuk pengeluaran ini'),
      findsOneWidget,
    );
    expect(viewModel.daftarTransaksi.length, 1);
  });
}
